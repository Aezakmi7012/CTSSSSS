package builderpattern;

// Builder class
public class ProductBuilder {
    private Product product;

    public ProductBuilder() {
        product = new Product();
    }

    public ProductBuilder buildPartA(String partA) {
        product.setPartA(partA);
        return this;
    }

    public ProductBuilder buildPartB(String partB) {
        product.setPartB(partB);
        return this;
    }

    public ProductBuilder buildPartC(String partC) {
        product.setPartC(partC);
        return this;
    }

    public Product build() {
        return product;
    }
}
