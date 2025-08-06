package builderpattern;

// Director class (optional)
public class Director {
    private ProductBuilder builder;

    public Director(ProductBuilder builder) {
        this.builder = builder;
    }

    public Product constructBasicProduct() {
       builder.buildPartA("Basic A").buildPartB("Basic B");
       return builder.build();
    }

    public Product constructFullProduct() {
        return builder.buildPartA("Full A").buildPartB("Full B").buildPartC("Full C").build();
    }
}
