
package models;
import java.util.List;
import java.util.ArrayList;

public class BookList {
    
    public List<Book> getBook(){
        List<Book> books =new ArrayList<>();
        
        books.add(new Book("Project Hail Mary", "Andy Weir", "Science Fiction", 2021,"phm.jpg",
                "When junior high science teacher Dr. Ryland Grace wakes up from a coma, he can’t remember who he is, where he is going, or why he is there. As his memory slowly returns, he realizes that he is the only surviving member of the crew of the starship Hail Mary and part of Project Hail Mary: a last-ditch effort to save Earth from an extinction-level event caused by Astrophage, an extraterrestrial life-form that is rapidly consuming the sun’s energy."));
        
        books.add(new Book("Howl's Moving Castle", "Diana Wynne Jones", "Fantasy", 1986, "hmc.jpg",
                "Sophie Hatter has the great misfortune of being the eldest of three daughters, destined to fail miserably should she ever leave home to seek her fate. But when she unwittingly attracts the attention of the Witch of the Waste, Sophie finds herself transformed into an old woman. Her only chance at breaking the curse lies in the ever-moving castle in the hills: the Wizard Howl’s castle. And Howl has a reputation for stealing young women's hearts. At least Sophie will be safe from that...right?"));
        
        books.add(new Book("Sunrise on the Reaping", "Suzanne Collins", "Dystopian", 2025, "sotr.jpg",
                "As the day dawns on the fiftieth annual Hunger Games, fear grips the districts of Panem. This year, in honor of the Quarter Quell, twice as many tributes will be taken from their homes. Back in District 12, Haymitch Abernathy is trying not to think too hard about his chances. All he cares about is making it through the day and being with the girl he loves."));
        
        books.add(new Book("The Ballad of Songbirds and Snakes", "Suzanne Collins", "Dystopian", 2020,"botsas.jpg",
                "It is the morning of the reaping that will kick off the tenth annual Hunger Games. In the Capitol, eighteen-year-old Coriolanus Snow is preparing for his one shot at glory as a mentor in the Games. The once-mighty house of Snow has fallen on hard times, its fate hanging on the slender chance that Coriolanus will be able to outcharm, outwit, and outmaneuver his fellow students to mentor the winning tribute."));
        
        books.add(new Book("The Hunger Games", "Suzanne Collins", "Dystopian", 2008, "thg.jpg",
                "In the ruins of a place once known as North America lies the nation of Panem, a shining Capitol surrounded by twelve outlying districts. The Capitol is harsh and cruel and keeps the districts in line by forcing them all to send one boy and one girl between the ages twelve and eighteen to participate in the annual Hunger Games, a fight to death on live TV."));
        
        books.add(new Book("Catching Fire", "Suzanne Collins", "Dystopian", 2009, "cf.jpg",
                "As Katniss and Peeta are forced to visit the districts on the Capitol's Victory Tour, the stakes are higher than ever. Unless they can convince the world that they are still lost in their love for each other, the consequences will be horrifying."));
        
        books.add(new Book("Mockingjay", "Suzanne Collins", "Dystopian", 2010, "mockingjay.jpg",
                "Katniss Everdeen, the 'girl on fire', has survived, even though her home has been destroyed. Gale has escaped to District 13. Katniss' family is safe. Peeta has been captured and tortured by the Capitol. District 13 does exist. There are rebels. There are new leaders. A revolution is unfolding."));
        
        books.add(new Book("The Little Prince", "Antoine de Saint-Exupéry", "Science Fantasy", 1943, "tlp.jpg", 
                "Meet the pilot stranded in the desert. Meet the Little Prince who tends his beautiful rose on a planet of his own. Follow him as he embarks on a strange and wonderful journey to puzzling new planets and finally to Earth, where he discovers the nature of love."));
        
        books.add(new Book("Bridge to Terabithia", "Katherine Paterson", "Fantasy", 1977, "btt.jpg",
                "Jess Aarons has been practicing all summer so he can be the fastest runner in the fifth grade. And he almost is, until the new girl in school, Leslie Burke, outpaces him. The two become fast friends and spend most days in the woods behind Leslie's house, where they invent an enchanted land called Terabithia. One morning, Leslie goes to Terabithia without Jess and a tragedy occurs."));
        
        books.add(new Book("Harry Potter and the Philosopher's Stone", "J.K. Rowling", "Fantasy", 1997, "hpatps.jpg",
                "Harry Potter has never played a sport while flying on a broomstick. He’s never worn a cloak of invisibility, befriended a giant, or helped hatch a dragon. All Harry knows is a miserable life with the Dursleys, his horrible aunt and uncle, and their abominable son, Dudley. Harry’s room is a tiny closet at the foot of the stairs, and he hasn’t had a birthday party in eleven years."));
        
        books.add(new Book("Harry Potter and the Chamber of Secrets", "J.K. Rowling", "Fantasy", 1998, "hpatcos.jpg",
                "Ever since Harry had come home for the summer, the Dursleys had been so mean and hideous that all Harry wanted was to get back to Hogwarts School of Witchcraft and Wizardry. But just as he's packing his bags, Harry receives a warning from a strange, impish creature who says that if Harry returns to Hogwarts, disaster will strike... And strike it does. "));
        
        books.add(new Book("Harry Potter and the Prisoner of Azkaban", "J.K. Rowling", "Fantasy", 1999, "hpatpoa.jpg",
                "For twelve long years, the dread fortress of Azkaban held an infamous prisoner named Sirius Black. Convicted of killing thirteen people with a single curse, he was said to be the heir apparent to the Dark Lord, Voldemort. Now he has escaped, leaving only two clues as to where he might be headed."));
        
        return books;
    } 
    
}
