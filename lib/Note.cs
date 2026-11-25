#region G
public class Test1Note
{
    PageNoteVM vm = new PageNoteVM();
    public void test1Accessibility()
    {
        List<Section1> sections=vm.sections;
        var section=vm.sections[0];
        vm.selectSection1(section);

        List<Note11> sectionNotes=vm.selectedSection1.notes;
        var note = vm.selectedSection1.notes[0];
        vm.selectNote11(note);

        List<NoteItem111> sectionNoteItems=vm.selectedNote11.items;
        vm.backNote11();

        var note2 = vm.selectedSection1.notes[0];
        vm.selectNote11(note2);

        vm.selectedSendItem111.text = "text";
        vm.selectedSendItem111.expretionValue = "10";
        
        vm.sendMessage();
    }

    public void test2()
    {
        List<Section1> sections = vm.sections;
        var section = vm.sections[0];
        vm.selectSection1(section);

        List<Note11> sectionNotes = vm.selectedSection1.notes;
        var note = vm.selectedSection1.notes[0];
        vm.selectNote11(note);


        vm.setNoteTitle(note,"title");
        vm.setNoteSubTitle(note,"subtitle");

        

        var item=vm.selectedNote11.items[0];
        vm.selectedFocusItem111(item);
        vm.updateItem111();

        vm.getAllKey();
    }
}


public class PageNoteVM
{
    public void notifyListener() { }

    private void save() { }
    public void load() { }
    // DM
    public List<Section1> sections=new List<Section1>()
    {
        new Section1()
        {
            name="section1",
            notes=new List<Note11>()
            {
                new Note11()
            }
        }
    };

    // M

    // VM
    public Section1 selectedSection1;
    public Note11 selectedNote11;

    public NoteItem111 selectedSendItem111 = new NoteItem111();
    public NoteItem111? selectFocusItem111;


    public void selectSection1(Section1 section)
    {
        selectedSection1 = section;
        notifyListener();
    }

    public void selectNote11(Note11 note)
    {
        selectedNote11 = note;
        setNewSendItemSelected();
        notifyListener();
    }

    public void backNote11()
    {
        selectedNote11 = null;
        notifyListener();
    }

    internal void sendMessage()
    {
        this.selectedNote11.items.Insert(0,selectedSendItem111);
        setNewSendItemSelected();
        save();
        notifyListener();
    }


    internal void setNoteTitle(Note11 note, string v)
    {
        note.title = v;
        save();
    }

    internal void setNoteSubTitle(Note11 note, string v)
    {
        note.subtitle = v;
        save();
    }

    internal void selectedFocusItem111(NoteItem111 item)
    {
        if (selectedFocusItem111 != null) 
            updateItem111();

        selectFocusItem111 = item;
    }

    internal void updateItem111()
    {
        save();
    }

    // + private

    private void setNewSendItemSelected()
    {
        selectedSendItem111 = new NoteItem111();
    }

    internal List<string> getAllKey()
    {
        //return this.selectedSection1.notes.Select((i)=>i.items.Select((i)=>i.key)).ToList();
        return new List<string>();   
    }


    // ...
}

public class Section1
{
    public List<Note11> notes;

    public string name { get; set; }
}

public class Note11
{
    public string title = "";
    public string subtitle= "";


    public List<NoteItem111> items = new List<NoteItem111>();
}

public class NoteItem111
{
    public string text = "";
    public string expretionValue = "";
    public bool isChecked=false;
    public string key = "";
}

#endregion
