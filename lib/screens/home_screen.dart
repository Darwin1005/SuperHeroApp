import 'package:material_ui/material_ui.dart';
import 'package:superhero_app/core/app_colors.dart';
import 'package:superhero_app/core/text_style.dart';
import 'package:superhero_app/data/models/superhero_detail_response.dart';
import 'package:superhero_app/data/models/superhero_response.dart';
import 'package:superhero_app/data/repository.dart';
import 'package:superhero_app/screens/superhero_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<SuperheroResponse?>? _superheroInfo;
  Repository repository = Repository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                cursorColor: AppColors.primary,

                style: TextStyle(color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: "Buscar un superheroe",
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.primary),
                  ),
                  hintStyle: TextStyle(color: AppColors.textSecondary),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    if (value.trim().isEmpty) {
                      _superheroInfo = null;
                    } else {
                      _superheroInfo = repository.fetchSuperheroInfo(value);
                    }
                  });
                },
              ),
            ),
            if (_superheroInfo == null)
              Text("No hay resultados", style: StyleText.bodyText)
            else
              Expanded(child: bodyList()),
          ],
        ),
      ),
    );
  }

  Widget bodyList() {
    return FutureBuilder<SuperheroResponse?>(
      future: _superheroInfo,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        if (snapshot.hasError || snapshot.data == null) {
          return Center(
            child: Text(
              "No se pudo realizar la búsqueda",
              style: StyleText.bodyText,
            ),
          );
        }

        final superheroList = snapshot.data?.result;

        if (superheroList == null || superheroList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.search_off,
                  size: 60,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(height: 12),
                Text("No encontramos superhéroes", style: StyleText.bodyText),
                const SizedBox(height: 5),
                Text(
                  "Intenta con otro nombre",
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(8),
          child: GridView.builder(
            itemCount: superheroList.length,
            itemBuilder: (context, index) {
              return itemSuperhero(superheroList[index]);
            },
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.75,
            ),
          ),
        );
      },
    );
  }

  Widget itemSuperhero(SuperheroDetailResponse item) => Padding(
    padding: const EdgeInsets.only(left: 8, right: 8, top: 4, bottom: 4),
    child: GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SuperheroDetailScreen(superhero: item),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 2, 36, 189),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: Image.network(
                  item.url,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: AppColors.backgroundSecondary,
                      width: double.infinity,
                      child: Icon(
                        Icons.broken_image,
                        color: AppColors.textSecondary,
                        size: 40,
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                item.name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
