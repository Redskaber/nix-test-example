{
  name = "tets_clac";
  nodes.test_machine = {

  };
  
  testScript = ''
    start_all()
    test_machine.succeed('echo "hello, world!"')
    output = test_machine.succeed('echo $((1+1))')
    assert output.strip() == "2"

  '';

}
