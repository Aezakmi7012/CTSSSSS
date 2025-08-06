package builderpattern;

public class BuilderPatternDemo {
    public static void main(String[] args) {
        // Using builder directly
        Product product1 = new ProductBuilder()
                .buildPartA("Custom A")
                .buildPartB("Custom B")
                .buildPartC("Custom C")
                .build();
        System.out.println("Product built with builder: " + product1);

        // Using director
        Director director = new Director(new ProductBuilder());
        Product basicProduct = director.constructBasicProduct();
        Product fullProduct = director.constructFullProduct();
        System.out.println("Product built by director (basic): " + basicProduct);
        System.out.println("Product built by director (full): " + fullProduct);
    }
}
