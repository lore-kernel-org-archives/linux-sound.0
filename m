Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797896753;
	b=JefnnTU73auL2cOcVyp0F5i+U0uopipu4csGRbL0a3Eh71QSRhBUYN+qXLhZC4yqCdrQ
	 mxojvwF+nYyhatCy6hxwCnsRLh5+hZADy/7jAJjSfphF4oBv3qN5d5Mk7d0/nVmcaMERy
	 p6vLho4St6hw/ue6bM839GonXGpfENTR6xFbfkJQHvnUYwaOrsBoLBJa0H1+h7FbYT2VI
	 thksX7btbAn9gMs3YeK8parqqQShdgczNNXjcyxC2wh47g8JVlRTCH+M84uv/tOHn+cOH
	 0lbqWbqk1O0Pc1eMiBLm5GzvUsmSUuCAYSHAlp7sLyPBatKHHaQJVakPgJWGDKugXfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896753;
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
	bh=Oe5fKFLGNCkzBL7CwJTOj8i1SpYYDC4TG7LpLD6Ro8g=;
	b=wPtdKpRgTSoF3TcZs0b37DpNJpuqAJn84AHcMtTfnuC+bYzjPGPDue7EZ+xBjcWA1xEa
	 hMMNGYPhPByjw/+WBJjJDgId71+3EdpaNzLbVnNn8tTFzQU9ePYsUYaFjfs0e8fLKrPuC
	 hv2XBFPsc3flVp92UIn1G2kJA9Z/DfpZKH5O71U/7UGPBAwV/qyq81AEgFievKwkaUvdV
	 vNra8OnzryUb7lzY29aEBqd4INusk6ZFjORkw9pEJONx/sY6dYdcFr39ODh9LG7P3UjOI
	 anT++s1gg3NEZX5zme1w8BPWaiH+P22FI3leb55A7YvxvJiHVRdhBN1N+5MuLbju63g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=azqaljj2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.68
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012068.outbound.protection.outlook.com [52.101.53.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDA2606A31A;
	Mon, 21 Dec 2026 23:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=azqaljj2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lJB1EjO3GKDNtAGxgTAoXmEXR+LYWYqta0AaZZNIZ5GRIXlTnIUN+W1JaUCk0u/bK+xjehQ/BoDqO+kfP5JNVV1X+E7LXETEzCkKii0JYnV+Sl8D//ZdQQnjeTqmOKVzB3E2OT/wdDlzrYhUx0QzCG6gMPUERjAjHbbnYydU6rAA+GI22uFVoeVZ2EhZkDfeB9X57aAnt1oIx4gYiLBduO1NDSkJZtBMWAS+pv+ZWY036xSgJPz1q1R/KUZPYsStwDlEIK1ZAMUcx7Fj6HXfvsqMCFzk/ehdr4nx40QzbOneNJLRmJUcKQG3E8h6j5GtfUdhZ85xEO5Eanq9vGWG5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oe5fKFLGNCkzBL7CwJTOj8i1SpYYDC4TG7LpLD6Ro8g=;
 b=dzv+rmGOxdMhAsfM6hzyLoLD293FRURZFKMetvdWqdvGwOEmUJBGnPFKVcNC9NrufP3AHdZAVvuHLh9cwjQfhgyPiSzkN4v5u594vL0BWPt0y9TMedGdKZlKReRTNWC81lm1UCVfqOD1FfSo9MZst1TgWRUIzmIBc7pmgVy31mZqXXhalhcg6igK7ljNJa2aYq6MM6MwJnvYZh/tY5FS5nugfBgOcbW+39SBmSQ976sn+IhOI3mEZFiHJOlBTu+CUOrk7KXPqw/k/sq8QluP/cImNI2dZCs+SsE12YOKggLHNlNahTo24FW1Kup03L8XeIrt1Q05baiguroz1eiLnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oe5fKFLGNCkzBL7CwJTOj8i1SpYYDC4TG7LpLD6Ro8g=;
 b=azqaljj2etiYTVBpowryg9r3tlnspZA28xH5lHwGceOlvcvXn/4X/uGGYE5det9R7ldmC6uw8mcS/QdpD7FMghJ80GAMSEChqLj107NJMf1heU1yaKFavVGWmbDUMF5Q7jNN/J9yiQy5zG/uYYJrNd/+cdAWZyYC59gbTEZIeDjSfocuYNBONvcjjCOwleHTG/4Qf+lsUOOnuIPJJslfkKilaN1+bjEjUjLkL6B0z15fJykdkFqappQw886da5KspoUaHpy3Ny8sB4GhKaGQ0qgMW2RVpVxBfOF/VKFrY4era8hHJL4/RIOJ3p0AVgB11FU5NU60f+F2luhWsOpwig==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by MW6PR12MB8997.namprd12.prod.outlook.com (2603:10b6:303:23e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 23:45:48 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Mon, 21 Dec 2026
 23:45:47 +0000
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
Subject: [PATCH] ASoC: mediatek: mt8901: limit the front end formats to the back end codecs
Date: Mon, 21 Dec 2026 15:45:42 -0800
Message-ID: <20261221234542.759762-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0199.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::24) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|MW6PR12MB8997:EE_
X-MS-Office365-Filtering-Correlation-Id: 8681e7d5-91a6-4b54-f7fb-08df5fbc896c
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|18002099003|261026140227099003|10067099003|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|56012099006|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 AnaDscYWq84BW9FvNM9tGqbmJwvA+cyscqjQR4YtUlTL8kC1R454d0Mz7txBnVHtTw07rQBimUAyvOojdEFKe2kHLbxKyzoK/bG1mzjBPkmag5soZ3p8LV9IyQWG8caANPq5nWPQVLV2+kILKnnM1ow7lsIcabA2m3fXNVCEwhN9sKDF6TugbNEiO6qZslsqksaJ26P4bTXG7V7cXWIJIWc3zw5rhmyzD6X1kZ3nSR9KcnJaY5jzZkeiLffqH6vf4MVl4bv3Ajqu/0ifNSMXli9wrXQxEcb6Gf/Z7lRZmJa/crp+/QjJLEdQHxBoWch0viImSVVTOS+Hah7gNxIQ6z2Yk6+VMbSFQCxELMJTSmLrPffF3/cgIDVaH4HxkEx8h8zAAfVBTcfKC/V4dgLiV6YaP59TlBrXa1DNfREGWjK1eCS5YitGa+4Th/PHlct6BGuCv5Ff3etqPD7EWM881Qx2Qykiej5zgwVLJq5K6rjPsHkXgxxT6jBtv+epM3Fys4/JQOXRIElpucgwNNTECfdzYjPnYD5xyRwXYuc2svGtBOxuGmpY2wNB+4IcshNep8xz7uyeRWiXMusEvekFETpKCIl+XE/KjVfO3l9ppKeH1jKsAWVsfz+xRmvIKNrSsoO+T0f46yaZaMsM8TJsf774NS9uMdAz/3OWU5fCR0s=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(18002099003)(261026140227099003)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(56012099006)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?o8iMjUAWkFoJgbe0w/lSY0MR5w+by2+9B942OIeoWUM+K+P4bk/4iXtehENi?=
 =?us-ascii?Q?9H0YVzBcPDya30pFv3t0B3SGFtJcLp4kxtAqWZ36m7ewZZfU70FdOZbqd2Nt?=
 =?us-ascii?Q?r5fEuShk7HrGKc24u2hII7bxPhgd20GYE88ACB4lStb+nO8v+SVQ7er+KuLr?=
 =?us-ascii?Q?KrGlVhYUKus9yrsQWv2glRwIv8g/yPWbLyfkfH+BORmr4h4tEZDtybSnf285?=
 =?us-ascii?Q?rqIPOWKxaqk/cMUELcOXWMVN5DywD1in0QEv1iAUrTIDJNa9b3eFEkKb62Ty?=
 =?us-ascii?Q?AbTDqPv96wZa/l88hLlxtQM43fEmgpDcT3jtz6RYe8qF+lGZ9wr7Sf65IdI1?=
 =?us-ascii?Q?2GCRd6vRcBYViUbd5oFo70VsUUCkw82HZ1F4Wq/0sRio+468wM+/5CAFMT2r?=
 =?us-ascii?Q?QMNkIooP16RVIUxzJThHJeuMygg1hPYEn/Y8oH89hBJSuaw4p6nUe4hKiTPY?=
 =?us-ascii?Q?VBFGTjsxdiAWSjctdiUwHtV0NX1e2n1+p8KzNFCZdxxxtimfxzxE3NskfK93?=
 =?us-ascii?Q?fLwQ6UBUrPrHwV+vXQKPQE6y7vy4Qjy2P0zwCkiKyNaYC7ZdJeJotG21xYIl?=
 =?us-ascii?Q?P94I6Jab+Aa74ys6935VtWrLFiKvxTFyyj2+9vqDoolPYiThvNZaFZxQME06?=
 =?us-ascii?Q?SDU404MK8L5OtcB3wHaLRcWujlYoX4eR6v3FSb3Qr0L97aIcIdRK8CmuJeGX?=
 =?us-ascii?Q?h+zHB2FWe/9mehs00UajBDduTnoNzikmIKsdnTezglBlW17iNQ8vgGBSvXJ6?=
 =?us-ascii?Q?0GHnQtq08nscsHF1HrMm/Yz5ccxqqiiatjndPpV3PW5XMZWnUAyX8mQITTCx?=
 =?us-ascii?Q?ImlRAlId/nsyuwjBLF3G7ywi03x86Nigx1OdG4/9VGIkFab6HAtaJvEaqnX0?=
 =?us-ascii?Q?/5yHGkzHehbQoTiCyWcvtepMMsatRASZmIHXlpsflnX5btIN7Kkuchu4Ha1n?=
 =?us-ascii?Q?EI1YQhsC1XGav8JhfL0hSk7N3/FsMm1CutieInd7SiV4kI2kACDbMYwbzhZ9?=
 =?us-ascii?Q?Vaf/VblYpvhiJHaCWtliy62p3NWjUSA1nWQ2HcT1Au9ffRR0sYT0uZoF/r8L?=
 =?us-ascii?Q?LyNrqZzNQVtmsfLYeLfBTOE3JUUfsxC1kwfSg00dNrsAkIe3bEKchh941hgP?=
 =?us-ascii?Q?3R2G5F2hQz5TS6QAVLT0UGyssoj+Y/uJPSAGb/7PQ9bWjz6/9Txaukds7Mzg?=
 =?us-ascii?Q?sZMoD0XuSPIoL5np6Mib1PtN9rTsZQwlkCTH5Or22GeTJdy+z6jhU3opopjd?=
 =?us-ascii?Q?jRrnI57SPG4Bvi9rJPhuQzciaNPtc5MxmwOroIkVkjhV7RYIZFxNiAzrEQ6w?=
 =?us-ascii?Q?P/BBYkRQckywyWMBJfTorDxjFw35a4KfvwfUqUx2uYK5+g/5qiCdvnSTfbXT?=
 =?us-ascii?Q?yZjB21hjVyIAg1xSkt1krIUVvqJXOcK7aAlvOdQhGlyYKcriFdeaFTrav74o?=
 =?us-ascii?Q?EM3Bj0Qq/fGZ7ZAIRmy8KFUV8sMxl55ihrXZXkzKqVFBJR4nnGGnG3B3aGsL?=
 =?us-ascii?Q?HKAQ1fafFZf+RzGif+3m4MNoeVD0/5+qVr/xEOYJcuNRxHnyQFAHl276c+5p?=
 =?us-ascii?Q?xR2GgaJ9XwTbjVe00uEVoKDhaat9yHbr6AfGTpEJeMOqETeDsysxha4bu4bd?=
 =?us-ascii?Q?jCUJBwGQpTZ3URtXR2Zb8slQ1McemBlM9OXiCYPnFwRb7lOZxXhmgPP0cHDC?=
 =?us-ascii?Q?UtIoP/5JesLZJV08kArxNXhHcJdYqn+ry3cNK03YEo1o8spDeRFic5/cfs8e?=
 =?us-ascii?Q?qW5rxq1Dcg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8681e7d5-91a6-4b54-f7fb-08df5fbc896c
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:45:47.6832
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mCyLN6HvTmI7AGzSyewyWuUjX66NtsfSrtTA2eWNQ3KrfNtnIxenzKN8LyhEHZlM9wPmIHZMfoDSCs+TwyCMiw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8997

The AFE front ends offer S16_LE, S24_LE and S32_LE. The codec on the
SoundWire back end may accept less: the SoundWire DAIs of the CS42L43
and the playback DAI of the CS35L56 only declare S16_LE and S24_LE.
Nothing limits the front end to that, so user space can open S32_LE on
such a board, and PipeWire picks it by default. The stream then starts
without an error, but the left channel is distorted and the right
channel is very quiet, on the speakers and on the jack.

Set dpcm_merged_format on the front end links, so that the PCM only
offers the formats of the codecs on the connected back end. S32_LE is
then refused on those boards. It should stay available where the codecs
declare it, for example with the RT1320 amplifiers, but that
combination was not tested.

Tested on a board with one CS42L43 and four CS35L56, on a downstream
kernel with the same front end formats and the same machine driver
logic: before the change S32_LE is offered and plays as described
above, after it the PCMs offer S16_LE and S24_LE only and S32_LE is
refused, on both the speaker and the jack PCM.

Fixes: 1113b44d452f ("ASoC: mediatek: mt8901: add SoundWire legacy machine driver")
Signed-off-by: David Cemin <dcemin@nvidia.com>
---
 sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
index 5b57c6bae878..7da488c594e7 100644
--- a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
+++ b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
@@ -197,6 +197,8 @@ static int create_FE_dailinks(struct snd_soc_card *card,
 		link->num_platforms = 1;
 
 		link->dynamic   = 1; /* DPCM front end */
+		/* only offer the formats that the codecs on the back end accept */
+		link->dpcm_merged_format = 1;
 		link->nonatomic = 1; /* same as BE */
 		link->trigger[0] = SND_SOC_DPCM_TRIGGER_POST;
 		link->trigger[1] = SND_SOC_DPCM_TRIGGER_POST;

base-commit: 4d035c8bc1f893589a801a206c3821b3893e70f9
-- 
2.56.1

