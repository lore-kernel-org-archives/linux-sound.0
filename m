Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920830;
	b=RMF58mFRbhNJoJUppGnr4CZWUT0cDBYzXsR8o5plldGpeP3wngogSiLebvDhYnx3f5NX
	 VYz34CkFEEpLrddVAgBdFUCcjSYAMQmB7iqsVlSjIU9fhGRVj3I5eiruV0MImZILUqabl
	 W1w2cg8MmMn6eiiamj/49inD2m6OksiucwDDiqTMJimm+I0PYgNqQRishsf/xq2dXUu0W
	 nzs3dt9BQQnBCY33AMZLi0e7SaBlHKHZu8fJRqvVn36/kGnnBkaaMhJKjge0Km/Z03HrZ
	 QJZG4LBAAFvFn+5YZPtZbf2FSedbxunn6w+cZ5vbz92ssZeQKZ96MMzMwfPx2jJ18/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920830;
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
	bh=q8VhdB+0LVYa25qKItAa0X2R0cJdtlXbUkxLMAG4ots=;
	b=0f5VwPB6A9hk9S4f7zcgHFT6OCH4z7K2B1RjK74vMdd0P1JrCPSzDn+jo2dpqkljqUlm
	 j3RzIAzook80agb/7qe3MYMmkiMz5yjP6rFgRigy1Xv5vRZmXrv+tWDULwiw+0BnG9gTI
	 dGpVEZc+U6HiKr42p0RyYkFU+eHQ6vzLcSfW2Yus/q/xHDiqUANuCKFdK3PJOFBfO7L2a
	 jGv9fw9oc2H5CI33Q1YrEgglqYo720s0CeMEZs3U+e98FLdupWj/mJ5RKVSmrDjaK1DMM
	 yOzQ371Zd8k5mvYBF48YrGlt49PfxSJqX/Vzs+JP9XgwaK1ipFP5iMwAx1GoyFBd76Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=U4HEOkxQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.83
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19011083.outbound.protection.outlook.com [52.103.23.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8910E606A31D;
	Thu, 10 Dec 2026 16:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8910E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=U4HEOkxQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E0wqeb2qgcs+O/2W37d5sePfF394ot3AoeLJ3N9c39AeIl38NyT5obECTYesi7nPgwN2l5PeyBYhwP0EeydAeTET8H6OKC9rLzoFWpbageNjKxSBy9YhtFGXnNC4o7+8VDma9Jgg+10QVXKSucz0oeM58MUCluLPe379hV+XqX23PVtYWwq9P0icEbti0pncRfjcW0NaO0JKQeVc1wzdH2drkbJHvqZAcEfq6nfkfCw6we+r1X1kPo666KCfmte42lkGSiEZaFPUjFPczliexEbhb90UuWxiwNIFewVbTdaDG2QiDu/Pd6UWgAtMWLlAybxjZTJjyh+QwUpzMQ4ckQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q8VhdB+0LVYa25qKItAa0X2R0cJdtlXbUkxLMAG4ots=;
 b=kky+pPniryvmZiCtwuBcJDUrpXY6fZvJU4GWZSoYbSm9D5oy2/fIr01up1UG0COrZ5pvIgD9lb+22iMlJ6YjbJ+PQlgVYY4awO4u5mEfhWx7KJykoeafiTG0PnNbieaFArmY9kF7VOAjqdKvZWRKwAC63FXfehYFJcQRZnHOF+Fs01YddrOZ7ugS3Cm8o7dliW3UP2Q/vvZBIFOyYPOYBk7ZTEneWboZhaXwPxIn1ZIKTOQKbmMu4dX19weCsbpJ9IjS2TZCG/fE/TU5HCT/YnKJwTaua8fbrkmwnWT0QZF+k8ShCp9fekwMiFcR/7qgra2srURQtDZ/NMdPW/409g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q8VhdB+0LVYa25qKItAa0X2R0cJdtlXbUkxLMAG4ots=;
 b=U4HEOkxQsmG7S+u/4IO5CSLKQlo90x6oxNe7XLfU60CIgSyoT5SGWhoRWgS5AXzlzy9JWH/0LmG76toUAFk2oZ0rIUkjbKZ6RxzncKuh1cozkL9QMSLMlUATwf0AQi8yxpzKWFv350QM5zeEQTHR72YWn9LXvUtRO93npF98jzn51wI48xAKwN5QSMgxm4QvRZKUOo2EbPAkGAqFTRiCL9+1wgGencYcA1RC6XOBuUhMsH4bog21okXyaNa48XDhbrzFvW4IwhAZV7OsszPY32mxO4ZapqpqwB6cpn933HrpF+k6k/M3fDkEtsgHtVPiYh7p9TJN7sK9xgl0FFwbwQ==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by CY8PR19MB6916.namprd19.prod.outlook.com (2603:10b6:930:60::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:40:24 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:40:24 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: xiaqinghuan@mail.ustc.edu.cn
Cc: alsa-devel@alsa-project.org,
	broonie@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	marco_giunta@outlook.it,
	perex@perex.cz,
	robh@kernel.org,
	tiwai@suse.com
Subject: Re: Re: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver
Date: Thu, 10 Dec 2026 17:40:10 +0100
Message-ID:
 <SN6PR19MB230366BD51EE222BE992EB45FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <730ae763.93068.1a25fb7e213.Coremail.xiaqinghuan@mail.ustc.edu.cn>
References: <730ae763.93068.1a25fb7e213.Coremail.xiaqinghuan@mail.ustc.edu.cn>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1PEPF000015C7.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::60d) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261210164010.55714-1-marco_giunta@outlook.it>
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
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|CY8PR19MB6916:EE_
X-MS-Office365-Filtering-Correlation-Id: aef36534-331a-419d-dc5e-08df56dc495c
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|51005399006|24021099003|55001999006|19110799012|8060799015|260925184616899003|15080799012|5072599009|23021999003|1602099012|40105399003|10035399007|56899033|4302099013|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?FiaSJ9KTORUiULrDmXHs3lLaWktMDVupc95T8/cAtx0+5rYoAzTRlOrOQstf?=
 =?us-ascii?Q?jIpgHrW0zUPOJ+Dd93ZgoEz1tHLb43Dlfv0VJyJgOkXRPHNw58RyXd0uhnPA?=
 =?us-ascii?Q?AAr9DkHq2742G0tsHBcN0RufsK9BjSOz1NxySpT8/7F6YUPXVJy20BTtk37F?=
 =?us-ascii?Q?+Iwusw1qaFkIT6HSf1gxRSJblj3Za4MNAV/+CTpApNS/qrEVNSQboE07rESq?=
 =?us-ascii?Q?LRuMBtnT66lBXS7fqaXHyZfFenvcmG2Nu7Ozt8lvmBesItJ6uwMwO8BF8vFQ?=
 =?us-ascii?Q?92Ys40vU34YhR93q+FA0f1P2cE9unhU4rslxaU1BhqkxoP0lAtTw+lOMHMkM?=
 =?us-ascii?Q?1qIxB1ktUORAHetQ7dx4J72EC7LvNICDbTprA0AIdEWcyjg/eTYxfdP3Aqcb?=
 =?us-ascii?Q?Vzt+krfMWRIMQP+kzaG1T+7p7T5LJoNAWKaBvwkq2yy/SutwEdWecHP+IcN+?=
 =?us-ascii?Q?qRCuN66ddyntzwSkQNwlwsiT7UaxjOqqEOWCtYx810Lf8TbwdgiDfbZA5m0o?=
 =?us-ascii?Q?eFUv8b8ZJBcp15nKbBLEyi9G+8dRJzuk0niitxh6TWX7OHLYWsnAUQLfsXG1?=
 =?us-ascii?Q?ESM00plmqlrPm8M4MySt+QxbJVmn46noF1b3eRS9Yk3GQyVD/eTiqm1Qugs9?=
 =?us-ascii?Q?rDBbPPIr3OfzlGUl6TL85hsxYuToeaheXzhKmHCyrnaALbNQZv6k/GW6G1Wo?=
 =?us-ascii?Q?q9HnJtLGXMnjBW7Udm4h9Q2LWAOJnLHplPXh5f94rqcp2LdHUSMKMFPWFDcz?=
 =?us-ascii?Q?GFlvqAgHsma7OPRHMmAcys2KEdDBrNr9HPnOwzkrJosCEFOkkBptagCOsa+T?=
 =?us-ascii?Q?ASswcSsfv1Vt39Rxv7OJhVDEgPKhvZ30r6xtJMbC1xmEg8gVGEBXU9/GFKYu?=
 =?us-ascii?Q?bPXFRef2v71bp+oWhVytPhnvq3SkvH992SO05P2CMt7eSiD21mRWJaHhSpBi?=
 =?us-ascii?Q?d4AzUQEO2jdyVlL509KLDp18FWmTZuD+tzLQVA/GFcgqSDbCkpdLF1pSENTB?=
 =?us-ascii?Q?kkAL/CauX42T++BzK7ecwZFd9z7H37FhDDltvFPGoKun6Qg=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nxyQ6jntapLWIzQp6jvFkY0dJ2qLDdFCrn3bv65aU9VHm8ZL0PzUrOUhbEFh?=
 =?us-ascii?Q?yRlUTqEuDxS04WnPtKKAKJKSag7ybAmnjmMCtKxBOmFKkS7qaAgk6mdi3JUh?=
 =?us-ascii?Q?qmL4mfKhecReuctfBMCFC6bJXBfzIyHPIjzTW1DzHe4OOcFWuY3jcEkxHXTr?=
 =?us-ascii?Q?wvcABsXnMnpsipbgepAzddluMOVE0fJ7X4NnqTHHkuI2fhNKKivF9xJZA6Ol?=
 =?us-ascii?Q?2wyJInFkYVsTooeME5zFzdRcZM/GyAWAJytOVwcjyUfOTMWVX1ANffGott+9?=
 =?us-ascii?Q?TpbfluLG/VFUptTFb7M/D6/TDmnkJd1ki5qGCwkMaX1JA4ewQkDEiAYW8Ww0?=
 =?us-ascii?Q?eGx/BvyXNOUsJ62sSJSaj77v89n47tICrRouJoUx04gZtySDPzPlyeBJiC5u?=
 =?us-ascii?Q?qJmGcDXE1mKHTq9IxNu5C2iydNJPgCPd1Crzw5G90EKVqwRmf8UffFb/+13W?=
 =?us-ascii?Q?GBcDJbK7SRuJm2FtR+9K4itaPtbQI/YOBkxRrPhUz3rTeIDAMMmATdsAWrCx?=
 =?us-ascii?Q?edUKEw/QKx1cPdLHyCA0w8Pu+zeoPbUgCmv+seW2NEUXxqyqS/cGPBLiaKzg?=
 =?us-ascii?Q?ZzLPWZJwYuUCw2KJdb1TMpMArfQw/s7UtYCnV9JHd3rd1/5HjUvLAWepgVxZ?=
 =?us-ascii?Q?mno/WTAE7xw8f9oEn7U3WZ59Onr0iG2bRw6LIiOIt/IO/JuctfUP0bVW8v+m?=
 =?us-ascii?Q?SBw3j11VNjgjoFvWbKZ7wRo8JngBumQbLrJdZU82ZDs+ILz38kCTKz3GiV6W?=
 =?us-ascii?Q?WDqrEGmasa3izAr+T06WW9KROrOqDPaTYcgaHOLU8jtNjsHJRZVQWCO2hH7S?=
 =?us-ascii?Q?c+ONk9qzBcUJTySvwNqbtMEcIGaO08JGjJ3fF5hgq017rsyACd2PtpMD/Osj?=
 =?us-ascii?Q?XnkXRpl1XsFCnX56fT/uTBDf0KIPcIanjKewy626d/evFiGQmqs/jXiSr77F?=
 =?us-ascii?Q?fGikSXhbkqYFiFYC9Ei3WKZptNIkKf7ESCxcCdLiE+QrAcClU1aPhkWskSQH?=
 =?us-ascii?Q?AirtGeZ2wuo7QAtJAjqDLa30fGtWTO4EGR6TbP4Am80jxSuYiHP50DAa0SZL?=
 =?us-ascii?Q?BQOEyYFoeKm3UxCtgqX061I3ektdTi1coYZ0xbzLYdgQx1xxgd7VaGY+L+2+?=
 =?us-ascii?Q?15rBVo+d7XItWmGxSqDAA1obk58qNAp2qGVT2u+tFqsNWjSDQK7PHLo5zzGy?=
 =?us-ascii?Q?kShtRaBj3QS4KdLMah8rVRfT+3Dzh5k3ZS16slp7nOoNln1qAJWRL2bhRxR7?=
 =?us-ascii?Q?4+HRLEDVMQ9Fc6lwg3xW4qBYv3fTDM1xt6Xhw2w67AdFqknRTYy2br3lU8oX?=
 =?us-ascii?Q?83WCe1N7Qy2K2BSeYgxBenAPLHCQpyL8fb0xWS51RHIg2iwCuA1vatugvRif?=
 =?us-ascii?Q?S9VvGZIeMrQZQ/xui1YaudCEKyTv?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: aef36534-331a-419d-dc5e-08df56dc495c
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:40:23.9935
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR19MB6916

Hi Qianhui,

Thank you for acknowledging my concerns.

Regarding the trigger-scheduled work item: you may want to look at this
thread, which Mark just applied for aw88261. It deals with hosts that
only start the bit clock at trigger time, so it may be related to your
case, though to be fair I only skimmed through it:

https://lore.kernel.org/linux-sound/179685900079.65207.10591789349078820177.b4-ty@b4/T/#t
commit 8b9cb258abf6 ("ASoC: codecs: aw88261: complete the start at trigger time")

Best regards,
Marco
