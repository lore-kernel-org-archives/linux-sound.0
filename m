Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796853089;
	b=1RutiXeTOug9qxYQxNYfXRqBgBMI7M2YK8Jp6aM1pBelRbvi2ksx+KVqpC7AIRtzV4uC
	 mvOTbQuYBt0LEDSaYoaxqV3hgI8cvnwi/zZpIvqzJwZbGMdvSPBLql7S7uHpty0wmbJYz
	 92uejWkLcOO/J/d8/8mOBsygqbNR13fzGyALjQFyYjlc+TqHgYMKv0C7uVCu1fDPSQBkg
	 iIKZpKtUhSIL357XPgWW8T9sXwooflsuJ85HqUpslvFtZBBt/pF7qyg2j5dnPVwvgh9H4
	 P4d+9qDQweZWERXJaX6/LoyCcpMEsisQ5xSpsp05OyTUFsFVTN4EOcB/BDvUb7mz/Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=ELWVKQN24lMFeSvrhJvYDZTD78CiVSSVsHyWDS9hv2s=;
	b=ABUOWV5tN7FSG2dTjohNIVsZboDXqgxQMgeC5ftyeVLtRe26UhU6dmuUl3cAG6N7t3j0
	 hzgEPKEYz5PRPbttMcGjS/PxO6MXLCrZpkvTAq6K5ngzyek1FA7SJDzGDcl/Bv0VgF2aG
	 TJWYo/f3jHPm3cRr5mDH7CUYX1wFgxIkJfWzXUUstG82IXuIJtf1ThNW9FpJzAdiovT4t
	 Ji1id6oHkF4D5XFQWRtsLo6HAPSbGM9yfMZtT8E+193qKXDDcj3GDHpuGRbIcmmN1WTTB
	 FkwkrPsUddrAIsh+ypmtqKpaBu9BE42CihouP95IBHLOUx0xgOcRlOPQgBXd40ev8EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=E8eb56nQ;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=B3uxQ0Lv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF9B606A323;
	Wed,  9 Dec 2026 21:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF9B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=E8eb56nQ;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=B3uxQ0Lv
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9JPuKk1728797;
	Wed, 9 Dec 2026 15:51:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=ELWVKQN24lMFeSvr
	hJvYDZTD78CiVSSVsHyWDS9hv2s=; b=E8eb56nQN/jTK9J0KjqoCEeeTpGpmEtR
	I03l67XSfRZopemr3PL0qTS23oW1YQrQ0aoVsvkNThfoCeU05wLTeCNDGVJ4LoPh
	SOvnp05pmNRq6yVbV8vGV13H8feBpAq6LuEL9Wmp4lrIJPwAv1OpwYDOtb2KJNQj
	HzPdjaMZZfZV97Y/ImF/4kjG7fnEHVKxoJa93N0+sgclZWVSCZ4meYyW/il+PNcy
	fN1hsk+1WOIsCgKQAlbnLMvbKx/oQsPNKKEvNGzQ41X5TajQMvrJ7OmWSL1E+YDQ
	QvrbdSzgaOR6f+elhlLufND4XeBh/hffaH61UtWkEGq9qVsUvoa3ew==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023088.outbound.protection.outlook.com [40.93.196.88])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jf9u70s5g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:51:16 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wlSWYqRnFakqIYThx8jTvgnU8050h53E2ZOBNF6apbNbeXGaq9mtoEMp6S4fxFpBpQpmUTtRRss/+wXv14sQnFu9z2j83OUJqD9CI3XVUxbEvRdqUzcZFyQLui5OQnvVOv7qUOgOcjdI4HUlzCetLcKh7Kig4agar1KZC05b7a3FQ5FupSIut2kyHU9cwD2Q8M3KA8xvkwJ/XMh8C07qqrM2m3sAvbJ6HowNhYDQjXwio13HkkHVWGZ1pnoOtCEr4g9VmtLrx2fzTRF9eZYLLu+jgAaahpFW60marOxqrOawtQH6TrbS0Z3e8hWVgxuEqB+tSM6AuHkfzBGmg1OG1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ELWVKQN24lMFeSvrhJvYDZTD78CiVSSVsHyWDS9hv2s=;
 b=bTMz006vs+q4IR3iEOWjniooGPjtSxcTptd4/0QV5Suw48S29DWSLJHcygxlw+jNJqPZbReyAnqadrDE+ytuo/IxHl7wxUc4I4oh80wOLUnELmawjqV7Ws/ZdEj+cZsi3Z07JfpvEIKMAfDcfbO5SkYBZV4haWW3D5y240V12JcgDoHQoKDlVI3ICyqtYH3AcXdgac2QnsXzCA/qxEpijA9+LkycYskX7Ipht9AmZIG7gqqBg9qeniRf0fCjjUXiyqMuUZsA6CYRxoR5i0R3iKJxPRtE5OAhv3ci7gy6JdmlM/OPNOCzgu8sOLWyyt5/DPFlyj5tFgNcO6d/2Ev3XQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ELWVKQN24lMFeSvrhJvYDZTD78CiVSSVsHyWDS9hv2s=;
 b=B3uxQ0LvrWkcOxdi7maGaR14au5KXhxZtKRdqlPPF+e0nCNM/DAkWw0RPMmFpxODU1K2pZg1mKYTAQm+ihvpJ4w/2JnGrAuqmT8vwfIutPM55EBmXI8Ja7dV+x436ccCstqCzIzshDqA5epqZls1pQ0vpsstl0TQZQOHfqFeK8A=
Received: from CH8P220CA0029.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:25d::33)
 by IA0PPFFC4C1E5CF.namprd19.prod.outlook.com (2603:10b6:20f:fc04::ce2) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 21:51:11 +0000
Received: from DM3PEPF000265BC.namprd04.prod.outlook.com
 (2603:10b6:610:25d:cafe::32) by CH8P220CA0029.outlook.office365.com
 (2603:10b6:610:25d::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 21:51:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DM3PEPF000265BC.mail.protection.outlook.com (10.167.23.249) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 21:51:09 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id CB2CB406543;
	Wed,  9 Dec 2026 21:51:08 +0000 (UTC)
Received: from [172.17.0.2] (unknown [141.131.157.10])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id CC9F082026C;
	Wed,  9 Dec 2026 21:51:06 +0000 (UTC)
From: Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
Subject: [PATCH 0/2] ASoC: cs35l45: Adds support for Auxiliary Noise Gate
Date: Wed, 09 Dec 2026 15:50:58 -0600
Message-Id: <20261209-aux-ngate-v1-0-ac1447f70f7e@opensource.cirrus.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAELNGWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ0MD3cTSCt289MSSVN20xDQzU6O0pGQTw1QloPqCotS0zAqwWdGxtbU
 AIJr3+FsAAAA=
To: David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796853066; l=1340;
 i=rriveram@opensource.cirrus.com; s=20261106; h=from:subject:message-id;
 bh=JqawtfYIzXx/6lISqJHRjCYZVP5YYEwFi+9rYOX4ERc=;
 b=u1jnWHAixDmkqJSMdgONF4OiHmB4sDM6Vgfr44P6TmZW+P5rW8h6sRhka/pd3SkHglB8eTBQE
 VCzQfQzVnvdBe9WoSUziYD6LE0cC68QabZXnWWMlr4mMbhiKcQsu57s
X-Developer-Key: i=rriveram@opensource.cirrus.com; a=ed25519;
 pk=k/iAEAtSPXvaWRDFupudzm6His7B7iJP1uiZ578a7Y8=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BC:EE_|IA0PPFFC4C1E5CF:EE_
X-MS-Office365-Filtering-Correlation-Id: baf3b85d-0c5d-4f61-a708-08df563e8946
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|61400799027|36860700016|376014|7416014|261022075727099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003|11063799006|56012099006|10067099003|16102099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info:
	5lnwjmlICgRo3P9naUOrKClRXZ7loOwuR3rMMd57lCDSBkdNUhYQbTdQaDTGpZJp4W8FbGdn0zrqmcTVa2AVI3M/1jQyWKTCJqhwnJz+z06n49SxE+rCR43z+gEwGnskbII5UzjOTy5ZN/8O7u3qxy56mzww8kPslZLysELpYauHdhmmkdESqL00iEmqKGHqa9YLf8bYpMUDMz+cSSz0JiuEzEco+ZSp8P6vsFu+UwDcuBZ2rHYJZZHXNFrV1dm+N2F6swyql6KE6pIbdoC8CLqA7u58T5p1hwy4zfYIfeTFy7HXJNqB+c7XxXxtd6wMoygnfukwwrNDNBTXsM66J5J5Vozn0avAf0NkMCobGm3CbpV287utcEfkxNfulrq8gWp2T6DlBoVXKswboGCqS7ye7QzLAbo6qxFgc0e0UqMTtYuTQJa2kTyKUkk1aOeAtRgSG6BVXYJ4w99adLin0aPzXR27AYFa7CxyPvSuNUIKQJ2LajGIjKNh/6w+lKWCXiD9t0qFqJsNO6Hd16Jjgq1Ap/nZv3WLuGLnR3KEiiRmIoyTEFTuI12QUplDNsRxaonNg2Xoqi9bhdVrs24nupFYkdB2zdTAcfrQKiZa3+OK5OTejOMO3cUBXKQCSFtL1jzQQtL8oZhdW3KQqE5sAjDm2XiAWxecFjAgYF+Wdc2M9wLJpB1GJNYxGCACxeI1WeYMh6lz+qNooHzSyUv2eg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(61400799027)(36860700016)(376014)(7416014)(261022075727099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(11063799006)(56012099006)(10067099003)(16102099003)(6133799003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	m8rsQasrA28PdGTG0i7RHskytDiklOrB9WFPuRkfa2IkHpnpPAN37Q53zULgSxCGafeMcaf7PVCSwJncyGFJdIzeD3b2vn90+DeF1AkBJjTYQvAza2v6DsaeExpXntxGM12c+1zjXdMBAUE37tcvc+/NZiJl7H7QgHc6nBV7EMA+JqwJkkff+e8ku7liVgxqnPQ9KfBAuwFEKsjJrSEnKMGqa8EfOBeFv6zplpjzkxT3XPdkFJkkaIO6foKyChl2RkARMijG0j1piFFjp0WVG0+3wEMIM2K2TIpSu51NcCgQGB7TN4127+baKaDKLvqJzuTJ6MzoMwKPu2dLgBtBjrNywf2jdE5I98JdW04kXSeW9xp7qahZr7Zy+eIKr/OTTKGMMZkjA6n61g5IOEyX1LFOVDnEpH6JUYaWwwbfyts51oQGd49uWajZ4qt/aJDN
X-Exchange-RoutingPolicyChecked:
	a+UMNqhw0klr7ByES691sALGx2JY/Ek5eJul8PaJleAbx/mWkAqbhZaedFkJMgWVpoVg5UTvrUJqSCqsZVBpm29AR/d4aEeADW1fYMW2axOzeD9e3ke2F0Cl6bJ6ohGVJQPT9/WGQtru4NtgJF2O1ojjoRGezHtFvNOIILHOIX5VZU6Zy1t7AMkojqferBXaDnhpy50U/kfDIOXAYY/+3HFj5aoHjlrm45Vt3FyATO3Nv/pwqVXrdhN/yswKoW7EeTbGAfgob9BkyctEAcRhgHjDsydNybDaKhESMNw35PjPok46lq67f8WUdnc4O9oX/Xqrp7w3MAi/wSs2RJGFTg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:51:09.8356
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: baf3b85d-0c5d-4f61-a708-08df563e8946
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DM3PEPF000265BC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFFC4C1E5CF
X-Proofpoint-GUID: -5Dc2Rsb9I3RhdlnH6HjIF0vA1AXV-lC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4MiBTYWx0ZWRfX9xFfesCbRLC+
 YrgASiiFk6Mfp6EK6zGZUZW3Mi4BDlWmg/xvaw8AIcdDAg/STqRWI2UGRbF/OyawLU2EM76KWxt
 w3P+pcXIkV3PJ7oKyFl4+18o6zXMNa0=
X-Authority-Analysis: v=2.4 cv=Q89HcI2a c=1 sm=1 tr=0 ts=6b19cd54 cx=c_pps
 a=baSawIpcEEtupL8iW46Hvg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=vI7QysXr8yzGQ5LaKLwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4MiBTYWx0ZWRfX+OILoMRrKxl+
 s0T8N3WWSsTL1ZzGSVnEf4Poej4iEdIPkOZ2syDdoqIq/Djjk9a+oIQvVrZXSqR+yeawLpjXQEc
 D9YcdWmsyB9RYgi512L+YBtUp+hQEq93Y4cTaORo6MwjpyPdNU/KFssVac7zuJd2OCqFDTI8imF
 pQthwjyS2xwLOB77tPQMfhiBn+M4ApQrATxLBO3AbuyQvYgEp3okdJjkH58l4dAjM/4A8VbrzOu
 L0FIAJzv468zQsEUEZXLtl6Q3tEJh/tySkrNR6Z7ho/Zu+XwjlHembIaJH/4Tj5lYOS1Z19x8h4
 c0cYa19sOKalbYvXD7Lk8TyXeIWXSSyRYkOs1b2MQv5khTkmD5vuXjB2bt9eDvPloagQ1Nv9cIw
 nWeW8ZUzIeZbZHRKO/NIYBBHO/AEkId0OnWP+V3Sm81ZsTwXCJlI8pqmhNpvcO5wXUg8SJkk8lT
 bVOgaoMdKNehzJzWyGg==
X-Proofpoint-ORIG-GUID: -5Dc2Rsb9I3RhdlnH6HjIF0vA1AXV-lC
X-Proofpoint-Spam-Reason: safe

The CS35L45 has a two-channel noise gate circuit that can issue an
interrupt to the DSP to enter a low power mode when engaged. The
auxiliary noise gate monitors the signals routed to its two input
channels. If both of the reference signals fall below their
respective configured threshold for a configured hold time, the
noise gate engages.

This patch series introduces boot-time configuration of the channel
thresholds and hold times via devicetree properties and run-time
configuration of the channel sources via the mixer interface. The
enables for each of the channels are managed by DAPM.

Signed-off-by: Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
---
Ricardo Rivera-Matos (2):
      ASoC: dt-bindings: cs35l45: Adds Aux noise gate properties
      ASoC: cs35l45: Adds support for Aux NGATE feature

 .../devicetree/bindings/sound/cirrus,cs35l45.yaml  |  29 ++++++
 sound/soc/codecs/cs35l45-tables.c                  |  70 ++++++++++++++
 sound/soc/codecs/cs35l45.c                         | 103 +++++++++++++++++++++
 sound/soc/codecs/cs35l45.h                         |  22 +++++
 4 files changed, 224 insertions(+)
---
base-commit: ddd6904cbc8ea9bb1bf862440bfb63a78c604ebc
change-id: 20261110-aux-ngate-faf652fbc41e

Best regards,
-- 
Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>

