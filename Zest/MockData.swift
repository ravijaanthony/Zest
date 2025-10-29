//
//  MockData.swift
//  Zest
//
//  Created by Development Laptop on 2025-10-29.
//

import Foundation

struct RecipeSummary: Identifiable {
    let id: String
    let name: String
    let thumbnailURL: String
    let category: String
}

struct RecipeDetail: Identifiable {
    let id: String
    let name: String
    let imageURL: String
    let instructions: String
    let ingredients: [String]
}

struct mockDataStorage {
    
    static let summaries: [RecipeSummary] = [
        RecipeSummary(id: "52875", name: "Chicken Ham and Leek Pie", thumbnailURL: "https://www.themealdb.com/images/media/meals/xrrtss1511555269.jpg", category: "Pie"),
        RecipeSummary(id: "52834", name: "Beef Stroganoff", thumbnailURL: "https://www.themealdb.com/images/media/meals/svprys1511176755.jpg", category: "Beef"),
        RecipeSummary(id: "52982", name: "Spaghetti Alla Carbonara", thumbnailURL: "https://www.themealdb.com/images/media/meals/llcbn01574260722.jpg", category: "Pasta"),
        RecipeSummary(id: "52771", name: "Spicy Arrabiata Penne", thumbnailURL: "https://www.themealdb.com/images/media/meals/ustsqw1468250014.jpg", category: "Pasta")
    ]
    
    static let details: [RecipeDetail] = [
        RecipeDetail(
            id: "52875",
            name: "Chicken Ham and Leek Pie",
            imageURL: "https://www.themealdb.com/images/media/meals/xrrtss1511555269.jpg",
            instructions: """
                    Heat the chicken stock in a lidded saucepan.
                    Add the chicken breast and bring to a low simmer.
                    Cover with a lid and cook for 10 minutes.
                    Remove the chicken breasts from the water with tongs and place on a plate.
                    Pour the cooking liquor into a large jug.
                    Melt 25g/1oz of the butter in a large heavy-based saucepan over a low heat.
                    Stir in the leeks and fry gently for two minutes, stirring occasionally until just softened.
                    Add the garlic and cook for a further minute.
                    Add the remaining butter and stir in the flour as soon as the butter has melted.
                    Cook for 30 seconds, stirring constantly.
                    Slowly pour the milk into the pan, just a little at a time, stirring well between each adding.
                    Gradually add 250ml/10fl oz of the reserved stock and the wine, if using, stirring until the sauce is smooth and thickened slightly.
                    Bring to a gentle simmer and cook for 3 minutes.
                    Season the mixture, to taste, with salt and freshly ground black pepper.
                    Remove from the heat and stir in the cream.
                    Pour into a large bowl and cover the surface of the sauce with cling ilm to prevent a skin forming.
                    Set aside to cool.
                    Preheat the oven to 200C/400F/Gas 6.
                    Put a baking tray in the oven to heat.
                    For the pastry, put the flour and butter in a food processor and blend on the pulse setting until the mixture resembles fine breadcrumbs.
                    With the motor running, add the beaten egg and water and blend until the mixture forms a ball.
                    Portion off 250g/10oz of pastry for the lid.
                    Roll the remaining pastry out on a lightly floured surface, turning the pastry frequently until around 5mm/¼in thick and 4cm/1½in larger than the pie dish.
                    Lift the pastry over the rolling pin and place it gently into the pie dish.
                    Press the pastry firmly up the sides, making sure there are no air bubbles.
                    Leave the excess pastry overhanging the sides.
                    Cut the chicken breasts into 3cm/1¼in pieces.
                    Stir the chicken, ham and leeks into the cooled sauce.
                    Pour the chicken filling into the pie dish.
                    Brush the rim of the dish with beaten egg.
                    Roll out the reserved pastry for the lid.
                    Cover the pie with the pastry lid and press the edges together firmly to seal.
                    Trim any excess pastry.
                    Make a small hole in the centre of the pie with the tip of a knife.
                    Glaze the top of the pie with beaten egg.
                    Bake on the preheated tray in the centre of the oven for 35-40 minutes or until the pie is golden-brown all over and the filling is piping hot.
                    """,
            ingredients: [
                "450ml Chicken Stock", "3 Chicken Breasts", "75g Butter", "2 Sliced Leek",
                "2 Cloves Minced Garlic", "50g Plain Flour", "200ml Milk", "3 tbsp White Wine",
                "150ml Double Cream", "150g Ham", "Spinkling Sea Salt", "Pinch Pepper",
                "350g Plain Flour", "200g Butter", "1 Free-Range Egg, Beaten"
            ]
        ),
        RecipeDetail(
            id: "52834",
            name: "Beef Stroganoff",
            imageURL: "https://www.themealdb.com/images/media/meals/svprys1511176755.jpg",
            instructions: """
                    Heat the olive oil in a non-stick frying pan then add the sliced onion and cook on a medium heat until completely softened, so around 15 mins, adding a little splash of water if they start to stick at all.
                    Crush in the garlic and cook for a 2-3 mins further, then add the butter.
                    Once the butter is foaming a little, add the mushrooms and cook for around 5 mins until completely softened.
                    Season everything well, then tip onto a plate.
                    Tip the flour into a bowl with a big pinch of salt and pepper, then toss the steak in the seasoned flour.
                    Add the steak pieces to the pan, splashing in a little oil if the pan looks particularly dry, and fry for 3-4 mins, until well coloured.
                    Tip the onions and mushrooms back into the pan.
                    Whisk the crème fraîche, mustard and beef stock together, then pour into the pan.
                    Cook over a medium heat for around 5 mins.
                    Scatter with parsley, then serve with pappardelle or rice.
                    """,
            ingredients: [
                "1 tbsp Olive Oil", "1 Onion", "1 Clove Garlic", "1 tbsp Butter", "250g Mushrooms",
                "500g Beef Fillet", "1tbsp Plain Flour", "150g Creme Fraiche", "1 tbsp English Mustard",
                "100ml Beef Stock", "Topping Parsley"
            ]
        ),
        
        RecipeDetail(
            id: "52982",
            name: "Spaghetti Alla Carbonara",
            imageURL: "https://www.themealdb.com/images/media/meals/llcbn01574260722.jpg",
            instructions: """
                    Put a large saucepan of water on to boil.
                    Finely chop the 100g pancetta, having first removed any rind.
                    Finely grate 50g pecorino cheese and 50g parmesan and mix them together.
                    Beat the 3 large eggs in a medium bowl and season with a little freshly grated black pepper.
                    Set everything aside.
                    Add 1 tsp salt to the boiling water, add 350g spaghetti and when the water comes back to the boil, cook at a constant simmer, covered, for 10 minutes or until al dente (just cooked).
                    Squash 2 peeled plump garlic cloves with the blade of a knife, just to bruise it.
                    While the spaghetti is cooking, fry the pancetta with the garlic.
                    Drop 50g unsalted butter into a large frying pan or wok and, as soon as the butter has melted, tip in the pancetta and garlic.
                    Leave to cook on a medium heat for about 5 minutes, stirring often, until the pancetta is golden and crisp.
                    The garlic has now imparted its flavour, so take it out with a slotted spoon and discard.
                    Keep the heat under the pancetta on low.
                    When the pasta is ready, lift it from the water with a pasta fork or tongs and put it in the frying pan with the pancetta.
                    Don’t worry if a little water drops in the pan as well (you want this to happen) and don’t throw the pasta water away yet.
                    Mix most of the cheese in with the eggs, keeping a small handful back for sprinkling over later.
                    Take the pan of spaghetti and pancetta off the heat.
                    Now quickly pour in the eggs and cheese.
                    Using the tongs or a long fork, lift up the spaghetti so it mixes easily with the egg mixture, which thickens but doesn’t scramble, and everything is coated.
                    Add extra pasta cooking water to keep it saucy (several tablespoons should do it).
                    You don’t want it wet, just moist.
                    Season with a little salt, if needed.
                    Use a long-pronged fork to twist the pasta on to the serving plate or bowl.
                    Serve immediately with a little sprinkling of the remaining cheese and a grating of black pepper.
                    If the dish does get a little dry before serving, splash in some more hot pasta water and the glossy sauciness will be revived.
                    """,
            ingredients: [
                "320g Spaghetti", "6 Egg Yolks", "Salt", "150g Bacon",
                "50g Pecorino", "Black Pepper"
            ]
        ),
        RecipeDetail(
            id: "52771",
            name: "Spicy Arrabiata Penne",
            imageURL: "https://www.themealdb.com/images/media/meals/ustsqw1468250014.jpg",
            instructions: """
                    Bring a large pot of water to a boil.
                    Add kosher salt to the boiling water, then add the pasta.
                    Cook according to the package instructions, about 9 minutes.
                    In a large skillet over medium-high heat, add the olive oil and heat until the oil starts to shimmer.
                    Add the garlic and cook, stirring, until fragrant, 1 to 2 minutes.
                    Add the chopped tomatoes, red chile flakes, Italian seasoning and salt and pepper to taste.
                    Bring to a boil and cook for 5 minutes.
                    Remove from the heat and add the chopped basil.
                    Drain the pasta and add it to the sauce.
                    Garnish with Parmigiano-Reggiano flakes and more basil and serve warm.
                    """,
            ingredients: [
                "1 pound Penne Rigate", "1/4 cup Olive Oil", "3 cloves garlic",
                "1 tin Chopped Tomatoes", "1/2 teaspoon red chilli flakes",
                "1/2 teaspoon italian seasoning", "6 leaves basil", "sprinkling Parmigiano-Reggiano"
            ]
        )
        
    ]
    
    static func fetchDetail(for id: String) -> RecipeDetail? {
        return details.first { $0.id == id }
    }
}
