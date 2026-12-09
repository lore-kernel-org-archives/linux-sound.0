Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810149;
	b=m2eX2kGdmkMpSDnvfqNcQmCTrak7dPMo1N68r/PNXwDFWa412JvNFxkDVOLlx14de58u
	 jlqXVR7rT2hePHy5JbXSsxBEcB8R/oekYIBrTZhCHoCi6vA9wvo2py1o8PYYCbP9TkME1
	 HW0vaMJqMq7u4IdCL4girl2WCaxZES0fBJiLt8kUfa5x44QsaxkvZ8KG/thQoLgmyFKtc
	 9X1onRqPkbc0Ulx7p4oo85VhHF1dy5Jh4kbx4Bd9BZP7hv0ZxLnAd9noFrjLkVlK1wri+
	 KAC1Ng9gJo1MlhSizOirZpcbyTyZVQ8tEfN6API+jmr5Eow/t3V5AfNK7t5w1L9YbBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810149;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=4zWXK3j6HJ5mYVXshFCEKcXgChQMO53Lh25suLwcZq0=;
	b=UkGahm/CntVIkCZcJLVkFD33MTTisKG3ujJaB/bOfJM7tPSeo4q2UmTgcwzYgh2A3DC3
	 1HWhHfcLuKnbMtrIpqx0BoZzKTKpSXbEja7sQH1yyr/ZQ4X6U1OAMZZLB5lT7ZIXN8ryI
	 ccQ/C9DYmwZWFHn1+5sScLP0TZCWD3j7HUAx3a2ZFQpSifsuBJ4OB1Lc+BM6JJewb+a2K
	 Aorj2+dnLsIbdWKTAks6ovF+HgJtCl6Ec0t/jQsoN1C18F0TMYTL5848feNCRY8C+Lym4
	 jN+KpNQR9sPo06fm3b2Uwtib/n7ScRAGNTD4XonTYHcdqynBjgwpshb3KLQ5kNVejiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hV69hsgw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013037.outbound.protection.outlook.com [52.101.72.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1F9606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 09:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hV69hsgw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PsP+9/EzM6DilZnkmdII8GNeYFN0YOvp/jxErfqKaorX7DzN9PuuwsOznmpeKftQPOFzo95lAjN7lQwQCaM806qekskW3mSGY6GteFSo4x1cMa+CECovN+NSM66lm1L20bZaAGUuy3RYflluTKiGdaztgN+lha0qcQbNDyksObBhHaYiHxXWfhzY/HUsycjDEZD3FTGi7Hj0GcyLktvT61ITkqVUZWvnJV/XgC+XM5MZLDSGXOsfLbks12UpELm1rw2YfvY/T4GrgYdSEk6vTLsDU6mpsDcNnlyMhrA0kfUhwKo7JBiUSjVu5Y3lvvw739rH3UA1iogaCwf0wegqtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4zWXK3j6HJ5mYVXshFCEKcXgChQMO53Lh25suLwcZq0=;
 b=Sl3c9k7AVpA7HvTTz2eAEaFzP+LFpSV/BZzxdDKxsEzEeK66dQ7GlagEnPC+D0+u6GON3e/yPYdjJM5LFNevTMXBKrhIuWQr0fFsYm7zj85V68zD22GodBazihSMEpHlxnwrHMn6/T2hDpXfOPtL6w1TnfdcrcJRqaYo9jKm0HvCpITj5yromrYUDBZ+rPHl0tbtpUVXVP+Ju1G4HO+b7sh616wzEcaoQwhXdpJgopms/Y2qhv0enX3L72nO8TSE3XKg5X3HyRTv+jRwnRT0TDFDXW22lD57jGDQ7GmpJzfVpoF4CnNsYxMAT8OAhurcktLOpss5ArcdVL6CXmwrFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4zWXK3j6HJ5mYVXshFCEKcXgChQMO53Lh25suLwcZq0=;
 b=hV69hsgwtik1gheRBa0FbJIrrfaa35OG96qW+Hfb+fvmKyYvQgdjrGsBRcOftl/xjluXJugJIeP3SbqPjNksbBdneR590YsHlergWV2ewcutLCEsyGVRIQDNlRmoRkp6UBtdFMNafMTs6DWrepVG7kxX0Nsc+pQKJ3DI81ZxQXjJ2QAWKEZb3B2GBRoJ2sq3TbGPuk4qcpNVygd3OxFRCGUZatKzjip4PJqkx4hS8K0tpXLvIf06ptB9NKXsccJnvhjsqMCcoTSvCleZyigCfmh0cOUrGjL+G7V3a7vANr4xo+PGQj+cNxBnslPyHU8bcVi9tx5hlLXAMLNabLW0HQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by DUZPR04MB10013.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 09:55:45 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:55:43 +0000
From: shengjiu.wang@oss.nxp.com
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: perex@perex.cz,
	tiwai@suse.com,
	kuninori.morimoto.gx@renesas.com,
	linux-sound@vger.kernel.org,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH 0/2] ASoC: soc-core: Fix DAI phandle reference leaks
Date: Wed,  9 Dec 2026 17:57:49 +0800
Message-Id: <20261209095751.2459995-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0037.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::13) To PAXPR04MB9351.eurprd04.prod.outlook.com
 (2603:10a6:102:2b6::17)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|DUZPR04MB10013:EE_
X-MS-PublicTrafficType: Email
client-request-id: b59fb4fb-f807-4c28-90c3-d65413d211d5
request-id: 19523f33-eefd-4f48-705b-08df55da9702
X-MS-Office365-Filtering-Correlation-Id: 19523f33-eefd-4f48-705b-08df55da9702
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|1800799024|376014|11063799006|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	tde1u8qrmJs8BcEAyjobZpzXpfEPQvn6uya/3Fy5Kqb8TbQ3aZwubxmN2REvxn6G9tQguSXhJIy4bL/F/VoLxIezLAXyrOIauZ2UIeCAuEbTv1/uG/3U3wdfJQyFoXB9ebGicY2xJaL0PqALUBoqr/6efP8B7W1IZNAHFyrgWv+JudT9Z3WbChaOWH+nqONCJoc7GwOA3laYdh2fOWHushsiLUMlkif+whGD7G4+rKJyL/IenTf7SkefitrmxXEhy9v2k7NXb1HBwD9Ra87L5XeI7m+Xs2wmHvFE7MKdG+pW2DJcsk6o4gB0fCHKrhSrVbD2XFRQ9XWW1I8o1h+aXhx5QWhRujcjydp5M2S7adxP+kz7Q18+ONbm/Ajkk9f3453Qi1Iu6JSyN0ItTpJbGKaMX3BDAQ/Wzm3wglxCv+fdTg8Jjm0RSAtzs3utwlOk69Bijrp8r0jAvxQnUIdZvX+6ZkslnMrOgetfHu2P3Gk+Ao+SHL14hzMKbt6d7RgNn36rMPaHP13R5+bfxV87xFhWQR3xgD0sf/HHosMzzGfU238G09RzoTQL5wWgGFUZPdKRbDlrcN1uSIs1OA+3tyudbtQMAPsFq086os0ku0KRilBXqtlc8BbZln3pgrhhErsmfMtTODralxDZr1dLbSCbnuv8D8kvnl82STsr9SY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(11063799006)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BLGHWxV1vyQwhlJma3u4dE3EWgfCbpt3D5yUXjbgPof7isRshRKNyobSYEvP?=
 =?us-ascii?Q?RGF6FWLD1msHjp/8z/soKTw1JWcXiB10kzAvmA/5snqzMQ1WMVgKp2uh1Pr4?=
 =?us-ascii?Q?raSZiuKUDB++QJbG++5nOt8RPBG4rNVztdqcdZJTfhnR64CPmXX4Ub/Y5fd4?=
 =?us-ascii?Q?iSzdmXoQ0d2i7DPxjA+7iUMeJHxK5YylNFIsmvaEaHOS+sRqq/dTYav6aA3k?=
 =?us-ascii?Q?Td0mIr8rnGL1QmT9pTeIhQKWOL9GGMnN5J+jT2YFK14oQu2Y57ENUr08vws+?=
 =?us-ascii?Q?FlTWqIbGn49PHNqU8vaYf8o7Aca4bjrKdGT6Cndq7zelrzuU3lRbZaLRKFFH?=
 =?us-ascii?Q?MVEXdsLSWch/Ij+uWP7sB7ccRZN0cIuInBFDbia++56cqf7H2faPyR8uBvCi?=
 =?us-ascii?Q?bSShmLCkZzFKH92zYHyIbJzI9q3U/DJKJ70efz2pqmGeh36ri7mQhn+DR/7P?=
 =?us-ascii?Q?bqJ+Tw+mzyYbHNAFTAwG5V6HBFLXFKnwxzwWQyQFbUXBJkZIPxTwWO8nzdbt?=
 =?us-ascii?Q?/EO9VBQQ0qWOJWUwqmgNaCZObfs5pG0pWCPH/e5G+EcTRth1tCVi5n7yKDnP?=
 =?us-ascii?Q?i7ZvF6PV6Yy1h/j14qBhmMejoOl3sXPSCeB78k8EZ5vWyCPA1z3jqJtlYM0H?=
 =?us-ascii?Q?Rp2s7lUrjzn8lXWg5r+nfJ7JlkJt7k5hn8DuxUDw4T2ISxwfXiUthmz1szDn?=
 =?us-ascii?Q?OC0vsktIO2y2ZOOPecQEzQEt6j/zSTRJMqC9zro2NXQyURmTzYb/u0ZkNb0V?=
 =?us-ascii?Q?qLObABsfOEm++qPct42zsVpX6BirGP9fqCWRLHsfd8pAveSijcF3FBt/ylMg?=
 =?us-ascii?Q?oUk1r/g5kavFIr9Yy3F4F9GQE4Z20LAz/tYdtq3fZmD1RVBTUigEBenJBK4t?=
 =?us-ascii?Q?dGWRCaBCOoI/TVlmWJJG23lNbOs6PQSQ4rNzMDstkmAs2H2cMPyDcuoQXXQk?=
 =?us-ascii?Q?CniP58tQpiy2+9P2S272d9owaYw7103OEvix5A4eOTVFuUDYQdzVpdJrgE29?=
 =?us-ascii?Q?bmqUOQC6Fe5SbbHHYjIJwegEuylzn9QOS0hFZNoAQMHHdjezfSIAcUn34qNX?=
 =?us-ascii?Q?syeLkLIyyZF2LMF2alwHFLPTX9DNV3saUJGPNU2aa52VAVWCop+ihQvM9Ual?=
 =?us-ascii?Q?GJITmQHDzFAVaWTbqwCFLG6+md11thzz+/GFXjwJ7Hy3WQnNXy+tHlSHjku3?=
 =?us-ascii?Q?AKz7hr+golTKuxCC69F6mKeyCFeCi+KEgH0Oi7AbBSQmmIauhFEH6HQvVFPX?=
 =?us-ascii?Q?ZFdkJP3n2coYl/AHaMeXD+u2QeMB4ksvJLbqBRb3qC5eIIXCfrN7LA8tLqtW?=
 =?us-ascii?Q?Eky9C99iHHKmU81bgoZQc1kDPHEl81dA6lOoFNmuaFT2+zilRxzwFcYN0hhh?=
 =?us-ascii?Q?Tp9K0GfasrcYZJrV0Bwx5GMpeh7yyeQRZCn8QDO1NYK0EYTyn3MHvG7udkcr?=
 =?us-ascii?Q?ylLvwmlNOub5c5PvavPJMhKf/xQk0XjGgSRUtXEUECCUAaqmMJ2DK6S3asWi?=
 =?us-ascii?Q?y4n7XVEAn0MDWTJP0XTqkkNp88iWYCJNCDc0I792r6/khniX+NMPv8zMo1oM?=
 =?us-ascii?Q?Q7T463qjcV/Wjk/nNVZJKlDya3j7ZslTLGDUuz+FgIHpnXa82cY7BVVITVYO?=
 =?us-ascii?Q?P4eocC7o6eiYxlUVNDyVGuvHkUUIivUd+sbWE/qOZkP7JliUYr3tF7myHtc3?=
 =?us-ascii?Q?ZhbNRkcXrAQD/3Hwc92radVFl3ISh2QoGb5YXfCnTEMnNrYfiYhEeEQKQgWT?=
 =?us-ascii?Q?VVxALVn+rRNfXt++rjG5NbH0/VSHfmbZOeSgLeO9uZoBqPDsL7Yi?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19523f33-eefd-4f48-705b-08df55da9702
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:55:43.6063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3Brzm0nMxZ1ko55zCs5NQnXVuGVgOGZ+a9A0uUn086o+P0nGu+WVOT8fHSjp4Al3Pght3VR2jnonatpSKxOVy1KKRfMlJIDZ8kTpJOIUyyXORx6gJl80MC9eajgPVVSQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB10013

From: Shengjiu Wang <shengjiu.wang@nxp.com>

Resolving a sound-dai phandle takes a device-tree node reference.
Release it when DAI lookup fails after parsing the phandle and when a
successful name-only lookup discards the temporary link component.
Successful link lookups still retain the reference for link cleanup.

Shengjiu Wang (2):
  ASoC: soc-core: Drop the phandle reference if DAI lookup fails
  ASoC: soc-core: Release the phandle reference after DAI name lookup

 sound/soc/soc-core.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

-- 
2.34.1

