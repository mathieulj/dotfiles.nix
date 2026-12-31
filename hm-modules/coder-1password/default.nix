{ ... }: {
  home.sessionVariables = {
   GOPATH = "$HOME/go";
   ANDROID_HOME = "$HOME/Library/Android/sdk";
   GOPRIVATE = "github.com/agilebits-inc,gitlab.1password.io,go.1password.io,proto.1infra.dev";
   CLOUDSMITH_API_KEY = "op://Employee/CloudSmith personal API key/API Key";
  };
}
