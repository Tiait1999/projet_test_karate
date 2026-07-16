pipeline{
    agent any
    // parameters{
    //     booleanParam(name:'ALLURE', defaultValue: false, description: 'generation de rapport allure')
    //     booleanParam(name: 'isbrowser', defaultValue: false, description: 'executer avec ou sans browser')
    //     choice(name: 'browser', choices: ['edge','chromium','electron'], description: 'Choisissez le choix du navigateur')   
    // }
    stages{
        stage('global stage'){
            agent{
                docker{
                    image 'maven:4.0.0-rc-5-amazoncorretto-25-debian-trixie'
                    args '-u root --entrypoint='
                }
            }
            stages{
                stage('install deps'){
                    steps{
                        sh 'mvn clean compile' // installer depondances
                    }
                }

                // stage('clean allure results'){
                    
                //     steps{
                //         sh '''
                //             echo "Suppression du cache Allure..."
                //             rm -rf allure-results
                //             mkdir -p allure-results
                //             echo "Dossier allure-results nettoyé avec succès"
                //         '''
                //     }
                // }
        
                stage('run user test'){
                    steps{  
                         sh"mvn test"
                    }
                }
            }
        }
    }
    // post{
    //     always{
    //         script{
    //             if(params.ALLURE){
    //                 unstash 'allure-results'
    //                 archiveArtifacts 'allure-results/*'
    //                 allure includeProperties: false,
    //                        jdk: '',
    //                        results: [[path: 'allure-results/']]
    //             }
    //         }
    //     }
    // }
}