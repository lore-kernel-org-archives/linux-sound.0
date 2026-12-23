Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797993740;
	b=XZ9ukQI5KwnDuNjjvhu51LuiiRvEains+t2U/SiW+QAM+IF98oOmsbBmOvYKZAkS9q/+
	 3iKkhnP2b7QK+iKLHCfcdT6+GB0sgcRmTVJTrb49xFMzcH4cYuF0vNpwQFD3PZO8CKsmV
	 z7FSAYLFJ/DcJ+n71x1OvrgHUNhTmfwiTbdHVm2HZQYfWuQqFfC/WXfZ2TGOWOdVcc2yr
	 bu4M4+SOMEj7arEp+vIU+8HrhhT80BpVxK7xFuKF1MBGVdSYboFZ3zB1KiFa6q4rAYoI8
	 g23rWWwOJzG7KscqvpshuEjbRWSl1z/7ktgTiKCxw8JpJ5NRunGlw9HabjodN0/17tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993740;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=aHKc0u3PGB1XOQRNNIOMDxXNiTRyLLjsomb9bJQlhWo=;
	b=qYp7XMPr6qThu7PMdqwxG/xkyZqGjhZI1xQnLIxOIYbxFTuXEa0ZnCQPey7BBe4kUmu9
	 rjq9v+z9ndP+X1v3n5byEfkUOew1rtZCRBQPO7Ed9xXWOZ6+AWsVlb0EtdLRd747Ko++p
	 uu/6RUPRTZS9HCgpNfwRQtzHyOihTPybg9hDRdnqPrm/FnTjJ4+j2Yscn+eGXzcN9kdKN
	 RH9lDoYDNVwhN/LUXLmh8LocOSDff4b2ogHJmJ2jGXyhlYw96+TSFJRhHsglQpmbkfiE9
	 5cIduPOH1+y4UGDFYfnSlWuTU6gsviybnJJ9AY2vM0DsNdtKddTldpBzdP2l+aF+0VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MdhCqEHM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.32
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011032.outbound.protection.outlook.com [52.101.52.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDD8606A31A;
	Wed, 23 Dec 2026 02:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MdhCqEHM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p10X23p+I0w3vKDdAL9y29IQhzf6ltpttIHp3EYC+iIKJBJLW3jQf1AEAaOyRVzvPhw0OoCqGpSXs1VI/zPl2Q2HOvIJkGaUwxrBx33L0xbPioV4RX7hulOZrXiW4MtpsGertlZItDSkJdGAcVPYDwH0In/aUP+xiwkSiqx4y8infP2dVokHd5v/DiVgECDdoUbTCbd+ebrUexXDlplkiHskXDbZAoIDZG4jijzXi5Bb2507AfVaOIkNSi3aC5R81Nigvym+N9fnqVJ+nfqSR2jZqGWpd8YXPwwPu3XOwcjSdAeCvFvMSswDaiar8Vrq1O3IVd1IwvA93DrgRT8AEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aHKc0u3PGB1XOQRNNIOMDxXNiTRyLLjsomb9bJQlhWo=;
 b=Odq2o1ZxI1Ir7UUN3wPdb92BLcT0TvHn23TLGY/9UqGmY6gFieSvT7bRHPRPD9kBQCPqgsKaNkOwVr41bxYGq+gsYrDIVjTJzgFrGZhFjI34uK6JqcgoIYF3ZWjsnL5iuBCpdTA2TOghr3V7vgamDPl1yasPIiT3skIxYiGLl/eOwle74JL9mwQBoFfm2SZ/ugq94Wo4jPmUywB5hCcetQ0cyi1PyzrsOujVad+PNinxhqmvqP3ipQJZtSXQ00GCY/Bx6XvU4eaBKGOHzwISqSQBvm9YVWqeoStwBKByQLQ+vn3CweApDk/ylPXSIg7efloCFemHQTl8TKce87GfBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aHKc0u3PGB1XOQRNNIOMDxXNiTRyLLjsomb9bJQlhWo=;
 b=MdhCqEHMPRO6j8DG2fejWSADsuIUx50BL/YxaU62lbhmoo2TYIXUBSsqMiLyxLAh1rqNf4xkwu1ar13pTuD9p0nVuIFxJLjq62a8QA/xcd3+9joOnjmd7ADCnf06Ft13iW7N0mdrGEWLby0aHjUH1yHAONoRyZZolGBLCY/Wh0T915FCtbPxmPUj/qdmUSNBQQ3Xib+Y5ZgAr53ihSSNM3bwJiVyBKl38dwW2HkC3Y6SbSSgU1s9d0rqYpswN8x9wqIHMAO/kvFpEJ5HSH+ol0Gaj8hCnXH4RUHCAqZIG268PVQEWeBALapChPrODSFDwLOjhk9u0QIRuDQufk91SA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by IA1PR12MB8309.namprd12.prod.outlook.com (2603:10b6:208:3fe::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 02:42:16 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Wed, 23 Dec 2026
 02:42:16 +0000
From: David Cemin <dcemin@nvidia.com>
To: Trevor Wu <trevor.wu@mediatek.com>
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] ASoC: mediatek: mt8901: limit the front end formats to the back end codecs
Date: Tue, 22 Dec 2026 18:41:59 -0800
Message-ID: <20261223024159.1820181-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221234542.759762-1-dcemin@nvidia.com>
References: <20261221234542.759762-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR16CA0008.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::40) To CH0PR12MB5089.namprd12.prod.outlook.com
 (2603:10b6:610:bc::8)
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|IA1PR12MB8309:EE_
X-MS-Office365-Filtering-Correlation-Id: a7289e7f-e70e-4943-115e-08df609e5afe
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|261028144727099003|10067099003|261022105027099003|261102123227099003|261022113327099003|261021121427099003|261026140227099003|261022075727099003|261026121527099003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
 vd/PW9w1hKYFwSbiLm50sGWvTiMvhlmIoN6mqetn+hH1EKBBQCrBappqeMN7koux5/+eP3H2ozcHeMPW2oJPTwhwk2aMcP0znuTMfvOOWlbSR7zvc/dUexQO5rzmq+GRqcUTWwdB3eTztBvm8VzHsQmfgVaMooM40T/Uodw3F4ONehtLaXjgvwn+Ysaj33TFBFP7iyimDdeY1rc7QMNXqn4gpJ9o6HLX0a3WLQcYvh7GcybyJecNAPIydTa1ri5qD3vzSC/ApWH3rItBzYwOtai5j8axAxpux2+QfFxWeKmlDsepbO8kdVEy2ilLk4HY9vyCbOMp0Opk2YOA2qihPjBlU2nclwab42zfLiZU/D0VFAA1nDKmt3IDC5A+JrxXDJY2Ehucqomz69mvWxS+exjpI7vDMSkMGI1B7YEltxn+Dk9w6HnoLdB7ImTV60vu9tb2odoEdoS1RmeCUJIteFun2eAPddVgqu05mEn0gQvIW8/RLwXC6Rs0+owz4dSuGB6bjOB1Pb/f0LlH/08JqxzNN4gLFjVy8m2to2kBjhkGnRRzueNCzQWS/lIMfjec0k+LUC/eOkiGhyGJ4M3cw8hcq/MJeWZUEngLBEpgyWeIoB+6UyyXY+Iuvk8w127wZ9f5yooTc/MvOJ8mh/lgE0/gOG22aX73zoLFCIYfQ84=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261028144727099003)(10067099003)(261022105027099003)(261102123227099003)(261022113327099003)(261021121427099003)(261026140227099003)(261022075727099003)(261026121527099003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?pN18UNLKAPJCTx7guW+Ds7pzdeD2KHhABNfkRYLGiOpnGd83h1GWhd4ucfHn?=
 =?us-ascii?Q?TV0JHnDntHpdkxJIHpdRmQYF9DAcidvbtqLmVULhdVR5c3vsF55G0TlRWSkK?=
 =?us-ascii?Q?01YNYcF5D1NSUf505PmL8hMWqAKLlaxfWKMo7W79KerhjAXkKwSYa6TUlxi1?=
 =?us-ascii?Q?NZIvqMTuyUXAbSFWKjNOHw5qY6dwpFNrFvTliSB5m8rbviPpcCySj04LJUme?=
 =?us-ascii?Q?v6Vvls8XJouoXbrDcivo31VIAeHyG6a7JlwqphiwQ9rGG4nFiQMWfiAZ0f1K?=
 =?us-ascii?Q?ixi7a4GHzW/IgJrl/Jtee7Jb5H6Er2RO2wqG+hWufcwQALUODyEJCVHFOZuC?=
 =?us-ascii?Q?WRZw61XpllBy2/7nrHLfxM+wVNag6lbIJaYX+ZeB2KvrZBAqrU6hRjeeIEn0?=
 =?us-ascii?Q?dLcozumIF9gTYOU/gL4ZLQA3rL+zVK9slv3Pk6y18mVUcZ7K+qDbykP8HBCm?=
 =?us-ascii?Q?AvSd48p7IQXmgejslP0GaLrzUPOiGlZ6K3rYjalMNGgrdgoYlu8FVFrf4geE?=
 =?us-ascii?Q?tT9WXCr2fhr6BUbqxiQyX3dojP8aRnHgRIpEGN/2yEW3qk2zgTH1Kn+ckJFz?=
 =?us-ascii?Q?h969Bge5ka0S9DtbSNLfOfj+MdQkk8soIkPp6Jv87mTKvp5SFdlXgy+SS8W3?=
 =?us-ascii?Q?vDdffQ7lxCceMGRsb81NVkNsBhWsrF+TbCrxzXz4jErnnZw1VVTS6ejue3He?=
 =?us-ascii?Q?+1hACAoJyj2OJDGcZYQhjBtlD0b+V67FAnUQ73mTh32HeDT0bxxhh6FhneHc?=
 =?us-ascii?Q?NYrWITgIRvo9VnjeDY3FAzf9xkMbS4Z1xZYkNc/Op7yJJprGNuYcOk/OoFPQ?=
 =?us-ascii?Q?qiDM9RbK/OmkYhdQNGQMDl9sqY43x7H0Ay/znKzIzW3JI2bbAiH0MPHWOMr3?=
 =?us-ascii?Q?3IgL1o1PF1PDYBeNRNX21J4CjHhE/mq+L9qHwMvpg0G8iiDr0sFHxpEJAI2S?=
 =?us-ascii?Q?lRbcrWTJ9SMCsEb9bREr66K5TzfZyM5ReXKGpdTsaTlPXk80i2NYUZQN5xoZ?=
 =?us-ascii?Q?DvkA/BY76umQypKW4unxP/U2JPOrtVesD4vkIR7B2owM7fRINiqe7Erdl5u4?=
 =?us-ascii?Q?dTlUXv/mbdnh0KhB8Dx1BWBMd6m+PAFB80l524JZ4k7XRfsTUXyr+hYiy/wb?=
 =?us-ascii?Q?ZAH4um08urOK9/PC2trPoTffUVYABdHgVuKYDLq3cr21H8zCZNpsATlQcgC7?=
 =?us-ascii?Q?B2uOxt798zu1/ZDvOBrzlzTbQ7tukGc3wmX5F8hxY2eZeAKkt3TgMjfTGqGA?=
 =?us-ascii?Q?uw6CqjIDKayKXxzg5mzssFpr6lBtziTTyofk7PLFx+D5Rxuu32VJmfrNY/OS?=
 =?us-ascii?Q?R+nTuugAPeQgMmBFErEIja+Czb+u/igEl6q6SZfXzf7YVJhnrEh0GV5g/dj9?=
 =?us-ascii?Q?bd+bNGF32ZDIOSztmf6FbhN40JLCH6X6DqjbPiNDMhPwhlaE8+YgrUQBiIvr?=
 =?us-ascii?Q?tdDIBOAkNJcX7Aq6eg8VPFPMhlepgWkY1NiWuNSUaw/gj0vDO3DSFOsVjBTi?=
 =?us-ascii?Q?64+gN205F9xPkoYHsDTROVujbe1xTELqsEzbDZacNHTUKL5PCIq4uealTdQR?=
 =?us-ascii?Q?i3hhj1JC8eEZnl8nhNYRM4bJHVKL7DXvsvLIN/QMW9P1BARikVK64aVAIrQ3?=
 =?us-ascii?Q?uhV38hZQ4rB3FfZMh+Ql/h0ZmXyZe7oiBWr+C7f/atg2nX5luvbCj3heBG7M?=
 =?us-ascii?Q?E9ULEsXek77fVvD+EhXmMD629I9fQaag/HCAzRaVkedZ0PT7R6rdijiNDT8v?=
 =?us-ascii?Q?8OyRP4W9IQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7289e7f-e70e-4943-115e-08df609e5afe
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 02:42:16.4119
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4RL/D9SdZw0DfS6vju09o0SmRqmY7WKc79ATNFKIwL0UrmFJYZ93s4D2oq0Gi8819VGGqMq9UBewgW5FWvVMdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8309

Hi Trevor,

Trevor Wu <trevor.wu@mediatek.com> wrote:
> have you considered adding dpcm_merged_rate as well, given that the
> AFE supports most rates, whereas the codec typically supports only a
> limited set?

You are right, the rates have the same problem. I tested it today on
the same board (one CS42L43 and four CS35L56).

Without dpcm_merged_rate the speaker PCM offers 8 kHz to 384 kHz, and
96 kHz and 192 kHz open without an error, although the CS35L56 only
declares 48 kHz. With dpcm_merged_rate the speaker PCM offers 48 kHz
only.

On the jack PCM the flag changes nothing. The CS42L43 declares
SNDRV_PCM_RATE_KNOT and limits the rates with a constraint list in its
startup callback, so the merge keeps the rates of the front end.

44.1 kHz is still offered on the jack PCM, with or without the flag,
and fails at prepare time: the SoundWire core prints "Async mode not
supported". That is a separate limit and not something this patch
changes.

I will send a v2 that sets both dpcm_merged_format and
dpcm_merged_rate.

Thanks,
David
