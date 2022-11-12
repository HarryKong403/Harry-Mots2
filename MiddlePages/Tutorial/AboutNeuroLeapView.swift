//
//  UserGuideView.swift
//  MiddlePages
//
//  Created by Cameron Candelori on 9/5/22.
//

import SwiftUI

struct AboutNeuroLeapView: View {
  var body: some View {
    ScrollView {
      Group {
        HStack {
          Text("About Neuro Leap\n")
            .font(.title)
            .padding(.top, 24)
          Spacer()
        }

        Text("Neuro Leap is a small business that makes engaging tablet apps to aid specialists in screening, assessing and training/teaching playful young minds. Our comprehensive series of both software- and upcoming hardware-based solutions inspires students’ creativity, sparks imagination, and encourages learning.\n\nWe were originally founded by Jesper L. and Albin Taro in 2005, at that time called Broman Tech AB of Stockholm, Sweden. Then in 2013, Albin reorganized the company as Neuro Leap Corp with HQ in San Jose, CA, USA.  With strong collaborations from various Educational specialists and Special Education teachers created a Language, Grammar and Articulation Screener Application.  This App is a revamped and expanded version of one that we released in October 2015.\n\nTo assure a high quality of our products, we work closely in a small team that combines a diverse set of design, teaching, and technical expertise.  Moreover, our apps are beta-tested by several specialists on many children, who are our best consultants during the design process and always have the ultimate say on the final design.\n\nAs symbolized by its name, Neuro Leap was founded upon the idea that we craft the solutions to help any student’s brain to take a big leap in improvement, in collaboration with the specialist because there is never a single person beyond the success of any endeavor; this includes the whole process of screening, assessment, training/teaching and learning. At Neuro Leap, we craft products that significantly aid specialists in their work and delight students’ hearts and provide kind guidance for their path towards acquisition of foundational skills.")

        HStack {
          Text("Philosophy and Vision")
            .font(.title)
            .padding(.vertical)
          Spacer()
        }

        Text("To serve the specialists through innovative tools and proven methodologies, so that the patient's path to self-sufficiency and independence is better supported and accelerated.\n\nWe are passionate about Reading, Speech, Language, Motor Skills, and Psychological evaluation and development. We are focused on screening, assessing, and intervention/training within these areas, in the best possible way. Publishing apps and original hardware-based embedded solutions for therapists, parents, and children for that purpose has been an outstanding way of expressing our passion and making it easier and efficient.\n\nWe are also keenly aware that therapists, and many families don't have huge budgets for purchasing apps.  This is why we made a decision early on to not only build the best products, but to make them as affordable as possible.  We care deeply about our customers and encourage them to let us know what's working for them and what isn't.")
          .padding(.bottom)

        HStack {
          Text("More info about us at:")
          Link("http://www.neuroleap.com", destination: URL(string: "http://www.neuroleap.com")!)
          Spacer()
        }

        HStack {
          Text("More info about us at:")
          Link("http://www.fenwickspeechtherapy.com", destination: URL(string: "http://www.fenwickspeechtherapy.com")!)
          Spacer()
        }

        HStack {
          Text("OT Screener 2")
            .font(.title)
            .padding(.vertical)
          Spacer()
        }

        Text("Since there are many apps in the that thoroughly tests specific skills, we wanted to create an app that combines testing many essential skills based on age, and in line with the common core. And that would not take up too much of the specialist time, in testing if the the student/client should need further evaluation.\n\nWe now provide the option of selecting time-limited quick screening of all types of questions and even enable limitation to certain categories like comprehension, articulation and grammar.\n\nFor Articulation, the various chosen sounds for each age-group are based on English Developmental Articulation Norms by Massachusetts Speech and Hearing Association Entrance and Exit Criteria Guidelines of 90% mastery.\n\nSo, in collaboration with experienced, licensed & credentialed Speech and Language Pathologists Bonnie Noehr, CCC-SLP from Los Gatos, CA and Carol Fenwick,M.Ed., CCC-SLP of Let's Talk Speech Therapy of Los Altos, CA, we combined language, articulation and optional grammar questions in an optimal blend. The questions are based on student's/client’s age, time limit and areas of focus.  The fresh interface will bring a new ease to screen the student/client, by also recording audio and automatically add it, as an attachment, to an email to send the result to parents and/or teachers.\nIn addition, we have an elaborate statistics report generation feature to allow administrators/clinicians to generate a report with 27 different custom graphs based on location, date, average score, native language, age, intelligibility etc.\n\nWe hope you would enjoy this OT-Screener 2 app and that it would come to good use. Any constructive feedback is welcomed.")
          .padding(.bottom)

        HStack {
          Text("Please send your comments/questions to:")
          Link("otscreenersupport@neuroleapmail.com", destination: URL(string: "mailto:otscreenersupport@neuroleapmail.com")!)
          Spacer()
        }

        HStack {
          Text("Thank you!")
            .padding(.vertical)
          Spacer()
        }
      }
      .padding(.horizontal, 24)
    }
  }
}

struct UserGuideView_Previews: PreviewProvider {
  static var previews: some View {
    AboutNeuroLeapView()
  }
}
