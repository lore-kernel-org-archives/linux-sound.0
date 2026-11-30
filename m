Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796003718;
	b=ZliEiGa0RPdTLtFynkXJVPWV3bEtXIooWCaS3e9oB6KhC8yMmoiy+43YPDZOothn06xO
	 nv+Kg/dJdGfHdOQaVm0Z4Nh2UJxxE9GxWfVxZ8KKnguWRjZ/PD5Es1itfBbuuVglqZjar
	 gqOGUCrx1JSMDrle6/+ri+p5/eyE26rGNePdZdhMZT7J5dyFydoVV/DObCJnnRsxXgUhe
	 +5be5VGSg0bnjHUCwkr5gYnN4HvIY+4i/ReS12uh01u5co/uijySNF9b7XTEv2nCp/n/e
	 1ioI5OInfLd8A35n6V9cpfPsfH+CMGScwBzERV3WiJh+yJAJ4I/rCKdIg4ZSXZCxM9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003718;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=F5FXO13kGlJgu94k3dO3uZkoy6BQ4COiq+ZlEfd0H+M=;
	b=c6iGla3B65tcl2WtQDHVj7UCescBiFCv16QLTsF0fNhycJOCdDG7LIREZyObzxYDNHAE
	 Q2fnxB91f/3VaQboGCf6qqE4J+sP658LjO8T+fyN5UqcXK51lUElqNJ/3Y5z0JayS1+Jf
	 9wr/54V2NfrlgxLqpCdbCt55Pshrpdp9pZdTRqb2IhetKffCdZSNHTIxnyIHGHNuAzlZu
	 8BYmrHer3XfKoVhOrS1+nF3Hcs63ODiTOm0llXMaRiinZCfye/eswwFuw9AlO+ZeUnwdi
	 x1eabj3M0wtnmHekZ5stWtrGt5Temy611vAdZGZzc1glPEky+a88P/Eqf0Ra23x0m/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lixiklvJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.48
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013048.outbound.protection.outlook.com [40.107.159.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B83F606A32C;
	Mon, 30 Nov 2026 01:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B83F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lixiklvJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h58/p1D5dCNRsa4LqrTC7pCo0nRir3n09mUnJmNy7geSejWHKN+OEvDMIWUDD67VEcSQp0pNo6B2aixIUCo3U+GzESgZWJ1Kk7dRglGWfuBPV4FGB6No1ct9iN5Vq2hhq/EmomAdpi5ZihgvRuGOk79bKNpwcLfZ89DEzi0h2hXzXlV8VRUH7iGnz+xvXW+1y1XOzbMlPDkFb0lwmZIljQh7qhxviawZoKY2beWm4Wgkg6hLVx00pZhStP9KZ6huKdkKCIC4gt9lRQZyrHVK1j5zVQFgVKMJ1Q515BtjqCWdQJKvgx4YBMH71F3LnvcY4QwAkaJ798LcmVaJeo39wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F5FXO13kGlJgu94k3dO3uZkoy6BQ4COiq+ZlEfd0H+M=;
 b=TeIvFm7+BeqRooMRhVHvJRvZkW8WS5PTvhgEH0+F0AV/PSgS3YiDQTbi8HHiMonDDnytRDsP0iyoTY4gGLGtO5j5M6vpZJ3oLOuAF+wujDjakNPrj2PAUosuBNPMBHvaj10nL0cXUrCN0hD/FpO6FaGorG2JSM3PW0+O7VFL7ym8Hj9z+9f3DdnJhDdeHpYbW5Y541+yirOhQNRGmTf/pnkraMHGiC/+CNwzicbGQJpWFfanJpEDWFgEA1S5BbfRq/mpCbUQYRVdMh+1PDx4VZFzntpj5Nq9YYAmpfIko4Vwhh/41/plskI73XQs/JW1dt0Zb3d4nUaKgNIa8+Z08Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F5FXO13kGlJgu94k3dO3uZkoy6BQ4COiq+ZlEfd0H+M=;
 b=lixiklvJv+BmFOMi12mHums++VnMM5dMSHkkauPeEnK8P5RzUMo7wH8nl+VpSBGD1LDCeZXuVzAMjjPRKMrTsNCy6BOr95K87OCR1C4A/kAoSxqG3fdeIfejCcYTW137irnyS82mU/aH11seyVii/F+8728J3c2U2rkeqGlPeNriA7OLbke1OQG6QN8J/IZNlOlIBummRnb6ICyZ0/+xoEJ6Uu/nouJHlj3Z37Ng4dUIaT5zTPzIZG9cpYpm3viFW0NQb26UmP1OfLls0dFoUYaPIFa86ex+WawbxdaIRFMXgVYmR+nvQFsqvEAI7X+HVP0I/MqI+hMZWXhJ+bPDnQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by VI0PR04MB11540.eurprd04.prod.outlook.com
 (2603:10a6:800:2c7::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:55:15 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 01:55:15 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Mon, 30 Nov 2026 10:54:44 +0900
Subject: [PATCH 1/2] ASoC: fsl_mqs: Remove unnecessary semicolons
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-for-next-v1-1-378732659693@nxp.com>
References: <20261130-for-next-v1-0-378732659693@nxp.com>
In-Reply-To: <20261130-for-next-v1-0-378732659693@nxp.com>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Chancel Liu <chancel.liu@nxp.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: SL2P216CA0229.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:18::21) To GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|VI0PR04MB11540:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ebd5c4e-2990-4018-406b-08df4e84fa1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|7416014|376014|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	Me39vf3QmJyGOcIuQm49Vsvgss4lFF6Ra/BC/7tNRjLfUrQjHXxtN2UOLAb+aF2VnbStpjSDkOcACfcExthB/LGmlRIEou8kGAyd68ztmxk28YxpuzqSOylJSCDhJMxeZ/IZfKq7RaS3pL7fT+kLbGd4A85BNVKdByfp38W/0nvzJoSk96oSkI2XrtpTFNuD5+GffZ+7xBYrVjpIaI5SNvSr3g/s0crs5SrerMz4VUilhC6EJujWE86LHd9L0txfywnE/DBlWc0/vSXCH66pPrLzuWsyPQdJIDKfsvU/3QQy9rKoVjnS/14Rz51m4hSrXCWyZokxfaKY5mb338XUp0ComiqPhXq8aB+w76NKfIgXyGZMoJA6yjF4jE6kHD525oZuJjJmt6aFP4Ock/GN73ZTC4uxJYyq4xg524Sc9zkozrnvhpenbwYeuSn1eXuLFGAVLWabPJwz5eKaX7wtXerMX5IJLSgF7wAA8itf7O1VDLZw/ISCEAOVUgZNBIrZ1eDmvqMVrsl520jiZg9Aakd5V1dR2Jkl4Mq03+NHmnimHH+y0SIVzcHy/lkKzc5YkdhXnedIKUOS8ZzgFbpxpfY5L+X8TZx+VdSaERFay6mU1oikGqE5xTQT+3HtwkOW7XOlJObF9fLYkKDhzQsmhqfFpsUvSLbnMFImitkv0VU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVXPR04MB10021.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bmdackxIa1Awb2tjSXhQOTJZRnVCNGlZUDFxb3NSb0IyS25rMHFDMjMzVjdN?=
 =?utf-8?B?WU5sU0tQazlDQUk5NFdZdzh5UkxCNnhYZ3lPVC82VC94bDQvTElDZDdmYXNP?=
 =?utf-8?B?SUhhWkxQN3NRVjY2UlU5VHdYRUFZdGNxMVptRkN2SThzZURWc0FqcXl6UzFi?=
 =?utf-8?B?T3lEN0llOE03WnFKdDM2dm5SSnpLOW5kc2I1aHNzZ1NCcW56NEtMTE9nTGhh?=
 =?utf-8?B?cFhWeExvUWR5RWtLNnZGS1JvRDJNTUZ1SU5GdWE1QzRQdVlZRVVoeTFSbHRp?=
 =?utf-8?B?QitBUDVKMGMwS1RMenhwTkMxMUh4R3pCTDl6VlhJY1k2cWZGZW1iRlBEMkQy?=
 =?utf-8?B?eGFIRXBJSkhQQVY4dnVTWVNGcWdOUTRzTFlTN2QxZTZjQmpZcCs5S0pocTl1?=
 =?utf-8?B?TUdLMWx5WVZMZEdzaHY0bkxJaGxRblozNUFHNDNjTGdkNlA3MzgvM1k5amth?=
 =?utf-8?B?Y0swS28yQ0t2S0p2VERzVlMrbHpkcjY4bXVCNUFjWkJaNzZ1V3FpZXhWakJK?=
 =?utf-8?B?am4vci80VkdZNmJMVXVOMEJKSkZXOERxS3JaWEg1dlRTSU5nSUFuQm00SzVO?=
 =?utf-8?B?OEZ2SWdFd0I3bXFUQzV1UkV2bGs1YW1pWkJzNDFTV0YxUmVKbHhhbmdIWndz?=
 =?utf-8?B?aTZpcUpkMExaRGNOMER5TmdQZmhncnQ5M1ZKREVrUnlQcWlSMG94aS9TUlBE?=
 =?utf-8?B?amlpcVJHSHMvSXo3TGg2KzJSWHprLzVZVGQyNFp4b3RkYy9VYzdRQnA3d2lt?=
 =?utf-8?B?L0F5Z2F1bHZlcFFmenJHdDRzQUc5LzM4alJMSS9ROEhwaFlnaUUvVW90ZXdh?=
 =?utf-8?B?WXZWQVVUL3JvVHdDTVJEREVIbGZGd3JSZzVIY1pLcUF4Y1BHQ0VEeGFKV3NQ?=
 =?utf-8?B?U1NYSk43emJCdFhrUzkwOGprRmduNzJmYS90OFV2ZGFJQ2RoTU1RMVUybDRz?=
 =?utf-8?B?MkhTbEpEdGIvMVZGelh2alB5aUNSaEp2emZCYWlMUmZlaS9TdDBTYnh1elZ0?=
 =?utf-8?B?RW1tRysxbEtQTHhmd3lraVdWWUJpR2ZuTkcyRVFBWkwrVitQbWJqYTZsWVJU?=
 =?utf-8?B?RXFMV0ZqUGRtaDhpRVJrNUc0aVVZZ3BVa2NsZFFxZkFhMk5MYlRnUTQ1aHNt?=
 =?utf-8?B?L3ZUUENDdE5Ceng2VHd0Si9HcitncG9GZTZ0bXQyTjNPTWVlazk1cGVpcDIw?=
 =?utf-8?B?VlQra2xrNXUzRlVpdkxZOU9EL29LZTg5VitCa1RKdi8zb0ZNVWdhY2lxVXBp?=
 =?utf-8?B?ZTBiMlZTbzQ4Q0Iyc0dNTWZFZTdPazFDb080bWJqcm9SK0hWTW4wNWNEVEFB?=
 =?utf-8?B?WTVjTXFHS1luRHdKRVhCWjNKb0paYkx0YnpHTm53UW9jUVkxWG9PcDJOS05k?=
 =?utf-8?B?dDFRUTI4RkJLWjd6VStncHRrRnJ5QWhRVW0rS01tWUU5bWhKQmJteWcrRUkw?=
 =?utf-8?B?MklYR1k3NEFTRU9oRUVJY082N3FNdnlhTUd2dmdlUkoxREwxNU1TWUJUbnlH?=
 =?utf-8?B?NjNuM3c1bk10OEcvcXRqTngwbWZQWGYzYk9SRElISExnY3QxeE9QT0JkUk9H?=
 =?utf-8?B?alBhYXN6SEZVSS9SaDZtc2cyWjIxM0JjWWZUVHNJWXRoSjNuNzh5TTFKaWZl?=
 =?utf-8?B?YlUrUnp4M3M5UXc0S2FUaXp2ZUw0c2NRWmYzaHlPSlFqSVkwb2pmKyttaFRj?=
 =?utf-8?B?cXB2SFdXUmlmdDFIa0R1ZFBWcm50eEM5RC9pVUY1dlZYbW5ydDg0OTJYbDJt?=
 =?utf-8?B?SnRjQjhkUWxpZ3NzMEFuUEc3dWVZNFZacFJ6eU54VVNRdmlXYUExN2Y2dm1U?=
 =?utf-8?B?T3pBcnZHY05xU1Y5b002VW5HZjA3US9NOVdQd0tudzY0em5maFpQRlBMZWE1?=
 =?utf-8?B?dW4vWFAvdXpNM0JWc2hUY05SdkhBOTFrdUFWZytEZHJBWW40TStDMjllRWhi?=
 =?utf-8?B?ckI3MDZYVGI5OUsvTVQwS1hleEtMSkUyZ09Fc0ZvMGg1RXc4TDdrU2dKSXdE?=
 =?utf-8?B?MnZFbDdWVDlITWlzeXR4aGN3N0lKQWZiSmdrcXc0UGtBbVpqRTVOVzNacjBV?=
 =?utf-8?B?Nmc4ZDVBam9wdGl3aTVpR2pTUnB1TW0xUDRSZDJHTDZJNTZaeFlEcExQa2Yw?=
 =?utf-8?B?NDBkTHB6SnFsL1ZPR3E2ZzM3NktHVGVhUHk2eXVvRmw0eHNjZkJJalJXNW9Z?=
 =?utf-8?B?dVBYUWI0SG1HZ0VJYXZ2WEo3TGN6YlBad1pPWVZYRFFuM2lyTmRNRUdoUWlX?=
 =?utf-8?B?dlBOeWZPd0k0NWMyeHM0bkxyYjRkRUl3c0puTW1DTm9aZmpqcFFHN0ZxbENU?=
 =?utf-8?B?MWdPdjJBRkJXZTJNZlBhVGlPbks3ZnE4NGc3OUcrL3Azc09zMVV1R1g0SExV?=
 =?utf-8?Q?VWUhO2aToWQ/LNMkwSrD0U1LoPQY+bVA6AzwO?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ebd5c4e-2990-4018-406b-08df4e84fa1c
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:55:15.0082
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LtOL7UHqzhuPg6solDqHX7OCAwNapMq4M7OO2dNAljhw9j/qFZEgrA6eYCovU4YJ4dvkaDO7sXXdAMrzoTPJkzKY5FGethQeYzd2PYJR7FzTr0yIQsHj5Lc6KK8Uc4AX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11540

From: Chancel Liu <chancel.liu@nxp.com>

Remove unnecessary semicolons after the fsl_mqs_sm_read() and
fsl_mqs_sm_write() function definitions.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 sound/soc/fsl/fsl_mqs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index fd4a5f4a56be..ce12cc79b9c4 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -87,7 +87,7 @@ static int fsl_mqs_sm_read(void *context, unsigned int reg, unsigned int *val)
 		return scmi_imx_misc_ctrl_get(mqs_priv->soc->sm_index, &num, val);
 
 	return -EINVAL;
-};
+}
 
 static int fsl_mqs_sm_write(void *context, unsigned int reg, unsigned int val)
 {
@@ -98,7 +98,7 @@ static int fsl_mqs_sm_write(void *context, unsigned int reg, unsigned int val)
 		return scmi_imx_misc_ctrl_set(mqs_priv->soc->sm_index, val);
 
 	return -EINVAL;
-};
+}
 
 static int fsl_mqs_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,

-- 
2.50.1

