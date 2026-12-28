Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798451110;
	b=WyL2KkMxw18o4LvhgR4K9UR/shuj9vSHGyu9c4zv/DZqTrknFOFK6nP8IesgqUnKheMo
	 Qtl2+E1suSHNSWXorBvvKdBd1ve9aP9wyaj51tW1/DrcWcWebIb27DP+GyJcb/pjX86AQ
	 b5NgUObSiuBHPWIya1tcMnBE4SleYQ+OrkEKp1iK1uOvPV8U4O1MiQv0P91luUGpoQsv3
	 p1IwEfwJE58zrodbkxXismDx+y/UpiAjWvzmVlOkBcNWrEZ+MmZHZmpZNebr4ri8QGxo9
	 e4REEPYvasPPUJl0hdhBlevlxQ4mAYMaKIDvPMoNovYywN/9gaIJYCVz/LjOsgAqLPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451110;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=hdqmnu4mx0U+gEIetyDEsttLiaacp1xGmSFKww8zTho=;
	b=X4Dy7Y/Dyhi9/seOKQX+oEmWWhzjoSncIpmccNRQvvx76JH/5ExexeDDU20ZIZ+Pldt4
	 6n6UrNgUjbI0H1n81AYhl5RVDE2dFKjcdILb4M50o1NLF6mSL2w4Fp04TQPA1AlTX7qD3
	 fu9V3/x4dMjMSsMCFDCWOQC8rgzjJyAH1ftB4/LiqMt/nx1SNLFBN2zEE2KSzTNNc9RMl
	 yRK+w+NqktYEz9NXGYxVNsifjhw7wknwK9EkNYAHZyR/Vjgn0zvMkbjI1Lz+yDLmb4NtA
	 Vf+GqasuVHpJKEStGnNHSEVxwyc+7P784HUhRxngH07K3kw6Yu2edCQl52JC01+yqJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b="R/W0K7Qs";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.1
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010001.outbound.protection.outlook.com [52.103.2.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A26606A684
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 09:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A26606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=R/W0K7Qs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DOD0dtCv48wpm/LWxofj4+BRDo0idEoDlebq7RXSN1KJHMeuHkXpJq8EtMvISG2XqqKQSY5gV33/KEwL46hFJdGQC4xHODtxUIyij0UPTnfjJu0Ts1rcoYD51lxpJ26lpjENkbcGr0yrKDYy6+jWSLwIpT5aGTtNy7omjGT999k6uJENfmlWQnK0GNNwwRkHz44KYA6peYk+I2v90kcU5iCIwFOqnRUJnYI9e6Y1zz22eW//fSaSdUgxFQWMTRGeiTRvqxin9wkQGrN7crZi9G49fFWy0KZkckH85un84hiQihEvQe3prWiky2KU2DKPiLyT+bhkMZW5qzcQrusQ0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hdqmnu4mx0U+gEIetyDEsttLiaacp1xGmSFKww8zTho=;
 b=xgpfenjFISaKHUyLEf58O0BvphF620r7jFZYNo0lO7AVnKiRwYr4yjidSeZZqNQn8PQp/xGfMOgSjIR4qGayjdD6YCx3AUi6CQYt7KqtsDgPGeGuIIkeFs9Pdaa9IO3o6NDjNwhcnUuX1PIxp1tq27jnjcV+AigMju8BxZSYQqniRbOdXxdHXpyMP/ilEhhUlxiVRzxk2+vOvfDwxIU2EnsnirbMAeDFDjwLbGfdX4UAx9FGMntgklOI1VjQRXkJwVT4Pwmv2NuKgoIywDjh9ozbdIcqBH003AbhBwP2mRo/Y1ofzZWxxZWrDi0/0nVlMedyLgOhGXzAYwfXviFhAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hdqmnu4mx0U+gEIetyDEsttLiaacp1xGmSFKww8zTho=;
 b=R/W0K7QsHBqapKzNYmKxWyP+4x2LtkhDEDv0pKFwHTHjAoTd8Or9TyI/dh3X1eFYGE7EiyqgfrY3wEfSd7EKhQ3fvk81eaqu9QEhO+T7kXUzdn6O+eaFK9kP3DpNB192A/JAd//Crql0UR8IIc0oTqOSoITNmdYCJuYsxb7WxdQL0W5spzx08XX773Bh9Y8MQIJZ6DtyemyCKVcK6X67b6uu0DM7BfQqxIAzxt/unejBwpMZvRAEVCChhmxyHC6/mREiQPrCdHRSe4tQaatcqeJOiYCFZFxjwVFdriS0Gn9NvyqdG+AOZwhPuf7JFKQ258Hzw6OuBzJkvU2pphycaw==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by DS4PR19MB9073.namprd19.prod.outlook.com (2603:10b6:8:2a8::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:45:05 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 09:45:05 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: guanlan@awinic.com
Cc: linux-sound@vger.kernel.org,
	marco_giunta@outlook.it,
	perex@perex.cz,
	tiwai@suse.com
Subject: Re: [PATCH v3] ALSA: hda/realtek: enable AW88399 on Lenovo Hudson
Date: Mon, 28 Dec 2026 10:44:53 +0100
Message-ID:
 <SN6PR19MB2303329FFFF26FE709B3AA1BFC22A@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261221121201.732704-1-guanlan@awinic.com>
References: <20261221121201.732704-1-guanlan@awinic.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1P293CA0015.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:2::14) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261228094453.11185-1-marco_giunta@outlook.it>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|DS4PR19MB9073:EE_
X-MS-Office365-Filtering-Correlation-Id: 43052f24-3a68-4f3e-d793-08df64c74062
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|19110799012|261223233016899003|51005399006|5072599009|15080799012|24021099003|55001999006|23021999003|260925184616899003|25010399006|440099028|3412199025|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?VAG6gbiEU1Kg0GI7YB7qDgXZAoH49Reoytrdv37AmIqUTPRP7sdQCUACajum?=
 =?us-ascii?Q?PCYi9FZQEPY4qgE2KmTdmZx9i35Rk5KyojdVQvkYtdnPXMPfUVmcVrQLDMr/?=
 =?us-ascii?Q?0gTmx4/bCDUNA9r4Nwc2vkOv9JytqIBoCnskomqeNMdaEtsvXSxlTWke58bB?=
 =?us-ascii?Q?jTkZ9jJ69D3szIjKIp4Ho07bEVO7/zgoIO0ji1CroaGOU/91Z9Qg5p6SyXcv?=
 =?us-ascii?Q?ep5i7cVfxlZ4YQEsTzmUr9Dt+PHBsCx/8/tZuZ7qnznOYHQ26I8LhSnpf0Ev?=
 =?us-ascii?Q?jb/R6xgh5ZjZZ7hI1hAllG8qWnqkn+Xo8vFT1y2JBLkuCHeSKmZHOrDFcbmc?=
 =?us-ascii?Q?o6diBYJofsVsQ8YtTkpWskgn/qADOu0JD0P/6D6GdJMGl/3e1JwP/WpigcqF?=
 =?us-ascii?Q?le56X4Ikd8WR2muWHTScDw0n3ZFBBvwH6UFvR6irSgg9YuyGsitp0W6PMRLi?=
 =?us-ascii?Q?DrYqnlI05d7YROzOsUZgbwq0Q+WG8uLsjDu6ChC/HkC3v6J0sgviIXuZSPHL?=
 =?us-ascii?Q?hLyUyzity+m88i2RhFPDtrQTXuTckRk5EiZxuiT1uJfQoNAMZib1LesnuS0c?=
 =?us-ascii?Q?wfEzy0NX4BZoBD5rIiUWSnoPRDwZZwQgo6aDuBXw9OUwSO7Xa/ayNnWbHg5a?=
 =?us-ascii?Q?R3gYOdZ+wjKREJZ5G1vv9GYZtoN9sOQrRViVtDHVG1wdA+ZXiMAPTnIarJb1?=
 =?us-ascii?Q?vU33Ya+VoCEWj228bCH87ZWWJuaUBRo/QaJGQ3hmNfYyBis7sscDhRCCB8qP?=
 =?us-ascii?Q?nn5vVw3VvHEsqiyPthTO+X9utY5US/EZce1nE7q6qImP2r0+zYUhT4yHXiIa?=
 =?us-ascii?Q?hqS5wcNRSf14/PviS1OwDdA6S5D1cEPC5Xm0MhJ/1GO4mgtqCrDPGfBL6zGm?=
 =?us-ascii?Q?pxXpHoYuI0BtZX4rMxpdvjmgZEVjHmKaInDFSKGR+Gg0+x+IjIuTq0e7DmpR?=
 =?us-ascii?Q?9jduBQeQAiu8a1Lu7J/GXjfC4PYbkILPwxLngo26NS1c+VyrD/Up34qWAY6o?=
 =?us-ascii?Q?lDFE?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Z1MgdeqwjJ86qHYk9XE1DMZMIb7gfttiE4F9PTrdiUgioX9A6N8aQRQgUay2?=
 =?us-ascii?Q?kA4w1Mpp9VW7sxQ5yAiWZnmYnyAH/uV9QbPaw66NAae8SvdRDI7LDlUjS/Oi?=
 =?us-ascii?Q?Gt21m2ieSpMX5TLKfmoczvMjJpT+u3y9WmIoSSMnQg0969T+WO1zOk8l5GuN?=
 =?us-ascii?Q?gIhPEv5FrGsmljnvpxH6uSalavnfBYzpYw5sn9LLs/M7GtvSvj1hqCQLkGms?=
 =?us-ascii?Q?b1Qb3utHwDAe0KNLFMF58NB9lojpTCPnjPhxz8b/VMvlFiFwkd5pUHVbszH0?=
 =?us-ascii?Q?Rppd4f2WehsE15mIDbSzgAaexFXtvsml82Nig4yd59TeXPgWChYHzi9z7ms1?=
 =?us-ascii?Q?9EBz5VkCUuFlN2SlDKAOl2fnp0UpPmy/4B7tpxcnSWHt8DRt9cXlD+pMkIPG?=
 =?us-ascii?Q?nOMbyN0WKue33qDrE2499w4YMCQSfI+jVoWj/iwTRpQsNkY2EQjsJdVVRoAD?=
 =?us-ascii?Q?AdH1ChyBttVo9pYjzbqisWlD7g3LOwBmP4a1AnWBHdeIMnkkfeRJiTeRvP53?=
 =?us-ascii?Q?kb41kK1Gy8moGLU77wGrfQNJGgpo6ckScAArvz7FUc0Mq7eh5Vi/aGyROO5h?=
 =?us-ascii?Q?8mhMrHK05js/6MpBRY/PUEs1okq9A/7nLuLsrr1X2jHtItKzH45AS6Mw8TlU?=
 =?us-ascii?Q?DMrOIGtzKVCq9dFmw47scKoZwi5jNQeQtp+13oEJtjW/QzF5/A3VrhWh5Yxs?=
 =?us-ascii?Q?/W87zl7PUG5iyDCQH+dhf5Q2oQLQjzLazu3TZFfCeEzbJfGf4Ixlgc7F7s8x?=
 =?us-ascii?Q?SJWV7sjJXQn3gxL8MKualeV/iU8wQQ3emd1yS1MKklLWt8/l2m4YOPUwsX84?=
 =?us-ascii?Q?0TkZNnPCFUydylhtRwXdFCZWSY7hfyhnEFtfsX70YSAWX5UZxM+eFDxnxEWJ?=
 =?us-ascii?Q?axsy6xGYFzOXyi9X8u9+h7pHWacCAoqvwtDzLLUntecLp0WbVw6QmaVFVjmf?=
 =?us-ascii?Q?DZKpFex3FNC9P3lwlrQ5npt1dNMatl0HEV5RiyzHbmjr2EAK5M5G95XWv1GZ?=
 =?us-ascii?Q?x6t9NyL1+8GdHmVImjX4aie7PBI4El+hlL7BnKmQKliNcR6YxyMGF+vQxGeo?=
 =?us-ascii?Q?A5uGQK9BCSAcq50rR0kCwYh5pEjqyOcUOr1e4RBHAYSFa3+lm1TYcGvhTQIG?=
 =?us-ascii?Q?dpbnY4mUazbtisEelJL9w2nJVfE4NgGSw19YUFZF4fXZivSA3NytVq7ZWH9t?=
 =?us-ascii?Q?ld9BKawyzWob8s+uakZfaE0aJlrBoNnE2fl5c3GWVPpVC3LCz4buooyUsbiw?=
 =?us-ascii?Q?EOZbjGZ0/P9T4+YkMOTt1ZQd/9p+SlobNRe8ecc6rdaIu9txz++TnQZR78jm?=
 =?us-ascii?Q?U9b20PGic7LYGgYC6quSjgfG5sbivdLr8N0rB1GEyQ2emWGA2jANLSHM5u0r?=
 =?us-ascii?Q?JTFQNbcreYxYuKMdfUQqgZDCm5u8?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 43052f24-3a68-4f3e-d793-08df64c74062
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:45:05.5294
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR19MB9073

Reviewed-by: Marco Giunta <marco_giunta@outlook.it>

Thanks!

Best regards,
Marco
