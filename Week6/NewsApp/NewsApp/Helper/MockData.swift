//
//  MockData.swift
//  NewsApp
//
//  Created by Mohamed Adel on 21/07/2026.
//

import Foundation


struct MockData {
    
    static let mockArticle = Article(
        source: ArticleSource(id: "the-washington-post", name: "The Washington Post"),
        author: "Karen DeYoung, Tara Copp, Dan Lamothe",
        title: "U.S. teeters on all-out war with Iran after more troops are killed",
        description: "A service member was killed in action in Iraq, and another set of unidentified remains was found at the site of an Iranian missile attack in Jordan, U.S. Central Command said.",
        url: "https://www.washingtonpost.com/national-security/2026/07/19/us-teeters-return-all-out-war-with-iran-after-more-troops-killed/",
        urlToImage: "https://www.washingtonpost.com/wp-apps/imrs.php?src=https://arc-anglerfish-washpost-prod-washpost.s3.amazonaws.com/public/4AWGL2EKO3KITT3MIHJTPCVIWI_size-normalized.jpg&w=1440",
        publishedAt: "2026-07-20T10:47:28Z",
        content: "The United States and Iran moved closer to all-out war over the weekend, as the exchange of attacks on civilian and military structures continued to escalate..."
    )
       
    
}
