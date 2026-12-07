
package models;

public class Book {
    
    private String title;
    private String author;
    private String genre;
    private int year;
    private String summary;
    private String cover;
    
    public Book(String title, String author, String genre, int year, String cover,  String summary){
        this.title=title;
        this.author=author;
        this.genre=genre;
        this.year=year;
        this.summary=summary;
        this.cover=cover;
    }
    
    public String getTitle(){
        return title;
    }
    
    public String getAuthor(){
        return author;
    }
    
    public String getGenre(){
        return genre;
    }
    
    public int getYear(){
        return year;
    }
    
    public String getSummary(){
        return summary;
    }
    
    public String getCover(){
        return cover;
    }
}
