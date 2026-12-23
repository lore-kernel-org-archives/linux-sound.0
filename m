Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797993999;
	b=HPSWfIXOqtMZ/IQkacs81hqrx4oDigkH0/dGa688U4SXVqwSu+hoQINBzzQDgGs1ol53
	 fFMGm6PKoQZCQoaHML1eoERmycKRiTx1SQG/3iPnFN+9fDohb3GfOOjrlQFlGhFWSZBna
	 bsjk0yupznR/UF50svlVosn2rtNqJswyubrbpwAFyRHOxY/FPujSvB007CvvViBIiA2UI
	 mAhXRUtOc5buuHmA8xmgKie+XsxNwCxwfEQCROOMut/YjbcKM22ucB8Oj1jXx2g83qUcD
	 bysr5ArMRZYOYIQsgOSAx0I9bk8NxuXhxg+aSe+E8paDLfTERfed6eNkGLtrDVOHSTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993999;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=7zexxEobxkIAZ8b+2HnwnYGVKde5wpZcTkRS76bzWUU=;
	b=4Ffb8MMi8Hu3WFHLY5HdjeLWlB3kbMYiTVc3bS1W4IFykQ2iNtfhW3vq7LxBLxB8GmCL
	 QxGbh4RK9mtq0G+jyufgEUtCMu0neZxXX9jnEZ1cmmuKqwcLN5LmfNy57yvyW0WQJjJD3
	 ADDPfuXhdmmdg5CmUYyc/X9lUCvjuppcdHYg3vsS+s4B9CMsp6ZVs6NIjrQN/Bmi0WHGB
	 hLrOfPreuOrtlNmojmKAHLyNgtd25EJ/KRT0TRxastt6my/VpRkxONN95OurGSzEUawzw
	 QynA/NQoFtmV9mvJkzwZ0jP/rZ5+WCMuBenaKPUGGdoBQ+hBD3DlNn741vu6rnAgPdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jrshQAN8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012044.outbound.protection.outlook.com [40.107.209.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC5C606A31A;
	Wed, 23 Dec 2026 02:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jrshQAN8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pATJihXy9RASSBejCZHdSX4D3fysp93t15OGtb74vSf8pB0WFQWoFyCw8udsXxl+oixeIpDNZOdOGjKpGvPSCbBUlRSkmXVMWhak6QZralWevOLSudUEfeofxF99nn7+UjP1SnFm7mjfBDQJmaJn3Tg2336n/4OSTic7Ssly1ACtG4e16tSEahl9mTO7KYsZzxju729Yq/Bfr4scSp7DQXtr4E1sQ5B+QS3Av54g55EWqXcoaZVkepGrSsKVfcXaVIDDiXOul9geAIhfxK5004/OFJhxwSyaajLd9uiN9GIv5TG39dfMpQQcPoQMeoSYfSqr2kNvOWUjk/VzcjUmMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7zexxEobxkIAZ8b+2HnwnYGVKde5wpZcTkRS76bzWUU=;
 b=yx3K9Q8ogBj4nd15c7VuMz/U+WmuFgO5aZuzSJbZYfyRg0z9po3sLTf5kz3g1/m1f30fWQfJcJHqulhxYQLTI1wCXM9+b0Ep5rm9twl1IptZX6mxr5JnO46zFwXpiKVbltAJD2UvhFYeLFtEY8av+aXgFNT8HDBOagy5rPm0URvasDxdYGNRZg3IsbAT7GmtB6CtmbVhQckmNrFiC/D4yBNqg5rW5Se6Hyfp381XSfx/ZAAYonSiSpGhnARBkzG6fO6H0enIFf/VcUM/8aYZKxnzQP+eu2fK2+qAxXNr4+sDWCopxuasbsKj/xPEXASgpcAzQTruVZJapq7R/Xiz3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7zexxEobxkIAZ8b+2HnwnYGVKde5wpZcTkRS76bzWUU=;
 b=jrshQAN8TfMRDBjzKXHRmq2ru5AUdejg5QsaAyc8/BwA8+BT1zSsTAFJvMsC/zn1ADhv5bhJb92kEzuw7VlF0FgftiV0+/4HdGdMne6g899hpRnaQJEbdZOmCnF+NQ4uGJh2DH7rRPuTFqAK+2wuDFlVR337nbR+QebgZPF0HpbrLyVt98S0cTn9PxPh0FhROdfnjaasl957vEDB9Yizm3KxHr0ImwsALMH1XKL7DLEPZfNqRxgG0hd5QTkcK4uJ/LBmpmxW1YqHZbPn/I+hqFWVAChDnA854N4sNDkDysbbFzPzUX4Uvzn7TBwGQxi6wMJdqXeoExJ2Zm6UM40wfg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by IA1PR12MB8309.namprd12.prod.outlook.com (2603:10b6:208:3fe::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 02:46:32 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Wed, 23 Dec 2026
 02:46:32 +0000
From: David Cemin <dcemin@nvidia.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Trevor Wu <trevor.wu@mediatek.com>,
	Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH v2] ASoC: mediatek: mt8901: limit the front end formats and rates to the back end codecs
Date: Tue, 22 Dec 2026 18:46:29 -0800
Message-ID: <20261223024629.1827937-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR04CA0267.namprd04.prod.outlook.com
 (2603:10b6:303:88::32) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 33d7c24b-7d44-4a32-ac0e-08df609ef3fa
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|261028144727099003|10067099003|261022105027099003|261102123227099003|261022113327099003|261021121427099003|261009223027099003|261026140227099003|261022075727099003|261026121527099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
 AbU9hp1ycCfhvmMvs4ufgNmpIImGJftGaWkS5UqB9wY5uu+CrWu03VYe9cUAarnhCx2jAtTHVjdv1EM/6HQ8OVNmPDJRK83R+rFuJk2qwC9DCDa5kHyHGOMbYvPfr9VOEvR5yW0VKW2pXDNu//Y8ZkwL0oH6foA2T8BZQbemPnnP5jyz8J28K3K0zPXIB3541fO/zL+4iZcnPu3aGRrXrf34/MdIS6Gzs2xvb12FenJEXAimydoB9XIckXvd9XnOWvj0X+RPRYaF5tS6VI3uENNgwdkhVR4r95Jy6zDWjQ8DAfEuxpQ2PhqYoThVpVMJ5Ucyi5/K4zcxzMh5Q5F0M9TgxCIunm2EriK9HWCOojdccZaluucQqb42Fkn4npMp6n5/tI/NeZ5aq2u8kmJdDkkfARqUi1yLB1eoxjxL86Oc2tY4hGwvdBjSF2+qMK5KQJvnBUQkgKpv7bhPmdiVxvt0q6/04T5Ty5Zf/u45YouRBWApGTjN32asdHnK7yN9PMxVPKW2kJVllLhQB0enJjh7SWW484CYvSQwFMI6wrJmHWs6aQLLgF4CCZuuOyZulvm/3Yn/oYKdM3yJxYu3tVqIKGsoyOKHiI5cy4H70euUBFgZ/uWIuoBcwCeHzbW5lJTQKIWoX88eh3oy+JP0rWduv27yD7xQhc3VJ9le/TQ=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(261028144727099003)(10067099003)(261022105027099003)(261102123227099003)(261022113327099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022075727099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?ddK+xlea8wnyPDMU+jyaXJ+IZzbNhP3BB/URkdJZYAwrSLG01krP8m8AYDPU?=
 =?us-ascii?Q?/2xXL0dReQQWHZ6qUHWi2C6ZbA9CoGhJS6MpiwWxieWw82VIGeKzd1yizo8/?=
 =?us-ascii?Q?2UxLloofToaLsGE+caEryd6Dy6FTJjl4gnP7dileD9lBd+cxfsOs5aZldmty?=
 =?us-ascii?Q?QcT5E36rZaPsbjUz+x6XZ/DzNw3kXG7JJRe1hD+30VR50y5rQ5TGLmo3HSZA?=
 =?us-ascii?Q?cH6ntxIAep9qLzSrl70zisjLFDTFdX0wxuolVMVQZuPLX1U7JDHsRNoSBo8f?=
 =?us-ascii?Q?kng/DiSj88j1PeI0YnGWUlU+8Po3PXJReV/sgSsFPoHjeES2AvVks4ClQkNy?=
 =?us-ascii?Q?1KmeLq+rpgNV8ODJoRq+Nh/+zL0JisYjPa9ji/MzVwcDMrFUfLijR3bIzb4a?=
 =?us-ascii?Q?yFTzJQP5iSgKiCwslIKwwaa37eeBKQF5iZKEnlfOvnxntGkwbZ/FUHbuhtG0?=
 =?us-ascii?Q?r7tRxlC3mmS6K/m8m84AdRB1AAVE1PR8+qT2GqiQps0ID5DOISpM+5fIDNN4?=
 =?us-ascii?Q?mOykLCujC1FeI6NwPedz0JGcO+eUG795fjMdgMncgoE6Z8hlaxCW/Hb0oHHh?=
 =?us-ascii?Q?3DNVbEGC9K4ZCd8pU1Kjl6oQKmEDS99qMvIJ0Sl/jLgBkccxcX99oUj6Nqbx?=
 =?us-ascii?Q?tUAY9uvupBrIfCVp+pLBtZbi+wAG0gJyI01sMqKZeKdh2mvwiHRqmJkMF5g6?=
 =?us-ascii?Q?JvDJ0WWE9a7/OS0zg31FxJuLNYv1cr7RFOEwMZuACPvH1g2cA9yJrFo2+5fF?=
 =?us-ascii?Q?118mabnCusiHvXKxLAlvkDQZdmvoVStgLO5h4d3sgKzR1F3AZBRWT5CTa8Ug?=
 =?us-ascii?Q?RePXvvfRaILbQVNoPEnIvUSRPM5uS9DtbO7tfrA5ky4coS1MqbAcYEYC+T6F?=
 =?us-ascii?Q?1kSuLdWn7NupBsYCP6qsVBz0Q1Z+9j1caWNjBegUArNiFxwXlzHwhq+KMlYE?=
 =?us-ascii?Q?3UtKysQRtQ+A4NFMN1R3l4/V9V2FLpA0+QGldsxD+RHZVEnfq5aFYiijgt5O?=
 =?us-ascii?Q?xnLp0Mh4W5eNjkA1y7T2uWiPg3Mo97Iptv01u1G0KIFS+4hDqMTsM5JSgqoY?=
 =?us-ascii?Q?tRbkD8/k2M0+LuYZYq0w6BqVZvVbwfoq6CcjSmQtc6dhz83DCnipQYMJdlYO?=
 =?us-ascii?Q?IIn1Hvd7HdRzQyzh7Cc5KW2xvaspffrWCDnhVO5TvocA3s5QNrpanfm1sFua?=
 =?us-ascii?Q?B3wmFBZrHt2zH190fjGhB5SFA2WzkpnUKvJfpRB0/oLLTBxdldzGxDTQ31EY?=
 =?us-ascii?Q?3463eKvu7saaRQ+au6SNAtZDwqpPqD/ES4uSC7tYZvphKeahWOO+8u6YCUfT?=
 =?us-ascii?Q?MXBKoyOuDIwPeFYr2yb8cAdVpBsC03N6KtFOpy6MyUtYPOOU4B9Wra/SYwfk?=
 =?us-ascii?Q?i2F+ssVMA4gY7K9SUNE9nek3nH/Tre0PQ2pKJXyZFl2jeIddKuS01ESSXOHV?=
 =?us-ascii?Q?7ciFPUFjZ+IqcvLmcPGb/3KH9X7XTAcwN/RlZ8gqqeE6g2qrm77b2pcdpGey?=
 =?us-ascii?Q?0ruHiSPPe5TJfIx8ObFiK5g6u364qupUuFunLH/3Rlva/z98BKigiZ0FoAnT?=
 =?us-ascii?Q?wYLLrFw7XujiMQZrAcB4myssZV0kb5/03rQKZmHOpGP/3hRwJMCLvGhkCbNh?=
 =?us-ascii?Q?6ti5EaBEo5dykW/6BTUdq4YTAX16IulpE9bNEAGR9tkRBamKBDwvpvqiW/dQ?=
 =?us-ascii?Q?DhynIfNxu8+eAPWLPAPHqIrORbUgSiYelWiHKZUqFgzmNihU+sKryarV0Dfc?=
 =?us-ascii?Q?tmozPjjB0w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33d7c24b-7d44-4a32-ac0e-08df609ef3fa
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 02:46:32.5694
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S17tray3Pnq1tfeqLnqxE6o3u/d7eqxyH2oI4W5GjHU25plcMyhEJreh0gsOdo7SsPleR3YNzcEJKOny3ptFwQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8309

The AFE front ends offer S16_LE, S24_LE and S32_LE, at rates from 8 kHz
to 384 kHz. The codec on the SoundWire back end may accept less: the
SoundWire DAIs of the CS42L43 and the playback DAI of the CS35L56 only
declare S16_LE and S24_LE, and the CS35L56 only declares 48 kHz.
Nothing limits the front end to that.

User space can therefore open S32_LE on such a board, and PipeWire
picks it by default. The stream then starts without an error, but the
left channel is distorted and the right channel is very quiet, on the
speakers and on the jack. In the same way the speaker PCM accepts
96 kHz and 192 kHz without an error.

Set dpcm_merged_format and dpcm_merged_rate on the front end links, so
that the PCM only offers the formats and rates of the codecs on the
connected back end. S32_LE is then refused on those boards. It should
stay available where the codecs declare it, for example with the RT1320
amplifiers, but that combination was not tested.

The rate merge has no effect on a back end whose codec declares
SNDRV_PCM_RATE_KNOT and limits the rates with a constraint list, as the
CS42L43 does. The PCM keeps the rates of the front end there.

Tested on a board with one CS42L43 and four CS35L56, on a downstream
kernel with the same front end formats and rates and the same machine
driver logic. Before the change S32_LE is offered and plays as
described above, and the speaker PCM offers 8 kHz to 384 kHz. After it
the PCMs offer S16_LE and S24_LE only and S32_LE is refused, on both
the speaker and the jack PCM, and the speaker PCM offers 48 kHz only.

Fixes: 1113b44d452f ("ASoC: mediatek: mt8901: add SoundWire legacy machine driver")
Signed-off-by: David Cemin <dcemin@nvidia.com>
---
Changes in v2:
- also set dpcm_merged_rate, so that the rates are limited in the same
  way as the formats (Trevor Wu)
- commit message and subject updated, test results for the rates added
- v1: https://lore.kernel.org/r/20261221234542.759762-1-dcemin@nvidia.com

 sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
index 5b57c6bae878..612e63554367 100644
--- a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
+++ b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
@@ -197,6 +197,9 @@ static int create_FE_dailinks(struct snd_soc_card *card,
 		link->num_platforms = 1;
 
 		link->dynamic   = 1; /* DPCM front end */
+		/* only offer the formats and rates that the codecs on the back end accept */
+		link->dpcm_merged_format = 1;
+		link->dpcm_merged_rate = 1;
 		link->nonatomic = 1; /* same as BE */
 		link->trigger[0] = SND_SOC_DPCM_TRIGGER_POST;
 		link->trigger[1] = SND_SOC_DPCM_TRIGGER_POST;

base-commit: 4d035c8bc1f893589a801a206c3821b3893e70f9
-- 
2.56.1

