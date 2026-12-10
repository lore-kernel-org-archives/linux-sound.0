Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913228;
	b=UG7aWWQtiU79fW0xGORmLfvit20KkEK4Tt949CDEg4a3pc9IUd0jnZgo4kJt6k0cj1kg
	 6r++Xh2iO5wpYKIYdyiP8N0PJiBHe/im8CiKK4uiuv10cbdzekCgWgT38mAhznAuAZSFV
	 2HoMrStF9agaa4wRsljiVR3ZsgRjTK2MqxojgoIpbjYjn+Ok11OH8uttG6kZ+PNo8yzoo
	 3homV06/L0K0olwEeGwlLCdKoCtiepCGXfWpT/2cI3TLFTSQHoAwQybaVGvwI7+rZR1QL
	 xfNq2rDpyw9eWbjZB+45hMSTpnwWYN5iuJSmQs7+8sOESAJoNr9r94xx9CnF9mA1JXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913228;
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
	bh=DxOF/X+YPHLS2pFCnJnFWNWXVHkeELEiMM3RNhdyjVk=;
	b=p6cK9qFvZ+UcqOZNK6Z37+TqBcHNc3iADHT1vx0aS91Ceqid8162ONS7zoZ7vfzNf4VG
	 1i7J2pbNveyBh/osgI1fLbJUSxhUc4Zx+/fgRm1PZpeoLb4ZpOM69OGh/8SjoCHo1vKpm
	 GFTa9El7fqFNRvnlC/GYQqr8fwbNt+1baPaGrFYqsH1lsnih/HzNPFiG+cz7FoAq7CdmP
	 Ogv7ZZoFLw4AgFqUaB0ooC4iEuOdXPtaMYs8/hqHcaxfGidvQ2WV5s7brO6KNQhJqXiLT
	 RYlvUu64NklfILYMf8iuIxxklXoaQATtZUZ+Lj+5VuXh6w3DjRi1wB8pUgi6t7m7FkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=DveTzppq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.78
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013078.outbound.protection.outlook.com [52.103.7.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63F9606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B63F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=DveTzppq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S88SAjYzYng5YZhS9DvxKFRl+ZlMaVEEPHmQXtcEHT5Jb/oI/xdPdM7RxFSlAn6v4Jxn9LbO4tYyoU7IoiAKBA3hWrK3xUxsNyz2PirTiphgVnt99yHWJKvBFdaEMQrzJ6iVDmzkM0osVGFOJugugJpDmTT+Xp4g4L2+rednOpAWYwiVkeSTVQBAIcjEyjUIgS/X0zNQ8lhbd2LX8O8SMOlUtLREOFSsjTynTEvPvmaVhhNTipvpIhNhGjhmFgVcGLw+gGpZkls2WLvg9kpYQ47BFdnTZrUXYv0CBzeLdF8R7PJMpUoTtmhH5I1+XhkI/CKIhL2w1aE2tRDpVp5dCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DxOF/X+YPHLS2pFCnJnFWNWXVHkeELEiMM3RNhdyjVk=;
 b=PRssm8JECVwW5xY0QRW6hBqGw1rVeRwhE5QgtrhMtbfXOZ1uM5bMgUgeosz0DmwU8XLTFPtNJYZZ2gTonKyMblSRb9AwXzN0zfq47TtoeJrvtamTcJJswasN1z2+wl229fULY+IsmkkDoWUM/ssSOYBBFszCzmvUr8rOQXbaAGnMouOcegkJ4UQiQCIZezXxT274+j38HW3MzzN6MEDvKNf+t/6aZkwsT2vdhg9Or2n32vBH2YgyEEISbk08ANCvGK6vMn1vszn8ghudsqeqKABI12tYa+0KiVNL9hEc5YviJjr0rrwM9AdcaxS/AEHpexGtBpnjz3Ppzv+7J3QZsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DxOF/X+YPHLS2pFCnJnFWNWXVHkeELEiMM3RNhdyjVk=;
 b=DveTzppqXyA/TpeeD6EkPXUznLeAjTZT5KTSOsSEpOhWgiDYhclkflzyKK2BwnAm1BJ8q5hIj3mSG1IK7NmzfBzNoH2tCJZJQ112+Zzi9hKn3XlYMtcot3EJ33S44XSQSztDioet4wYQXXsMGNJI/JTpvD3FHbx6a5mI4G+bFa8zo6YPZg05lDGP6deBnxMGXwRDEUF+bSfvP9JeUNTBwlDc6ujGTX3uLGneZDLvfts73GvPD+54tWUWaAIN/6xpf+hHbyY1zMM+2wFqhxGZq5ghZknjYGvdbmxtDgIUj5ZtiCXV0xZ6ifj+PvCNeG+HHq8XpZS5ovw/W5S+r7944w==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by MN2PR19MB3887.namprd19.prod.outlook.com (2603:10b6:208:1ee::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 14:33:46 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 14:33:45 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Marco Giunta <marco_giunta@outlook.it>
Subject: [PATCH RESEND 6/6] ASoC: aw88166: fix the expected value printed in aw_dev_check_sysst() error
Date: Thu, 10 Dec 2026 15:33:21 +0100
Message-ID:
 <SN6PR19MB2303050E6434BDDDF8E10E70FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2P293CA0015.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::9) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261210143321.36412-6-marco_giunta@outlook.it>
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
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|MN2PR19MB3887:EE_
X-MS-Office365-Filtering-Correlation-Id: e04c3312-2e20-43ec-ca51-08df56ca98a2
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|12121999013|15080799012|23021999003|41001999006|8060799015|19110799012|25010399006|51005399006|260925184616899003|24021099003|55001999006|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?MHZ0J+DMb5Lfhrre/BE6feRRSGef6V5Z4J3Qe/3DeIMvYTpn3DYrtdWXtKYs?=
 =?us-ascii?Q?evv/jzvwnE6CuRK3CY67EI1rWCMVAJnIjMwyH4sSPvk8N/+1Hao1Q4hNPjrg?=
 =?us-ascii?Q?YNCldfydYEc/s4ULog2ieaNro4B/OUo/yz7zSuLM1cu9d42MWQ+gCfqDILzM?=
 =?us-ascii?Q?OdDb4CosKDQWJmX4x73QHZ5PcAngXxsJCd9uVy8qws+vEiME/v0JzIU4ivm6?=
 =?us-ascii?Q?twFVvwUC2CKEbFuWa1YJqajWKgC42o9nupnv1HggA9t2Cur5YBb3jJaq2gTW?=
 =?us-ascii?Q?h8hWLC8OlyMaI5Y585EysoPKUPnu0xrQ841IXM4zAMVXYz7gkyvrJh45uX98?=
 =?us-ascii?Q?8/BVuI3+sR5OS6i11IY2WlZuGyzULdOmkCcFlw94cwlm2W2SfUir7hfesSaN?=
 =?us-ascii?Q?TL5fRF9dcvxGRjWI4dFkug6cQItX7Bm8UuOKAasiD9dNvQGReUyY91Csx8B2?=
 =?us-ascii?Q?GgkvWLdH1iHIPyf5F4zU8ZHGPDRUYoU62uY/+wtGwWEZiZkOfZLzdWlx6Cun?=
 =?us-ascii?Q?MLNWZdxX2iBUyGuVSr/TN55JEJXYBqzMmMb4YzNZ5bBENMEsE++LLsAoLX5z?=
 =?us-ascii?Q?2O1CeF3IM6nMZSCQyHOFkAHIxDd0zxuKOkouMKE9vFNQlS5pVwatHgmzRpx4?=
 =?us-ascii?Q?Ywls+TB2l85oWf1CWZb9eeMGq3rwnFiOSiAzbMWIZ3YgQebmPhMhBrFC0de6?=
 =?us-ascii?Q?t3P9V30vZtpycWlrtMdhzI8i+g6YW6FmRoLORggZFnTsz1Sup0ugUo8/s0x1?=
 =?us-ascii?Q?v2jBSi+bGpHOCv0+DpgG0GyiYyYGg7YI1BD4JX3iJ/ZLiVlpsyRX508lt621?=
 =?us-ascii?Q?aJyrdL7LhjWuDzNhIpr25LoVQgFfnodivwU4z05xjjjS2nejrPOUbtv0ml3U?=
 =?us-ascii?Q?JLu+/ZyK3gcgTADCe2r1geiiAPB0fNyayhRv9cIJIBfkhEU3xUBfbiJNeCgY?=
 =?us-ascii?Q?WUFe4iGLzdw8K2/h9FPbaJYAvfrIwY5aGx8nuIf9gVn8k6ExmbWhqVa9elO/?=
 =?us-ascii?Q?Frw0+ot9YNHYzNhZTvie1/4tn+5F3Pri52bZcJiUGvjm1dJrfOvzaZwtNUBT?=
 =?us-ascii?Q?QSLrvTi1?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QwhrhV/VXUOE5hnV8JH/OFDsQJTYlBO6SgxT2uJLBddlLyaCP8ayJPfQjL9O?=
 =?us-ascii?Q?8YENr+Rkj1TSkNv9X/mK8dXfWRYKV405W5DMmE/2HMgsNEvDmxmAchA3PSiA?=
 =?us-ascii?Q?p2ll/KqgUYozG3UuC1DSbi5IJA5BnK+y6a0YAu/UKJDGXHWZEjHc4VxRspkL?=
 =?us-ascii?Q?2QDcat40vgNfqKSWN+wZDUO5ElJejdWe34xmqac8gHke9bbTWEr5Q65tX4BQ?=
 =?us-ascii?Q?+o6u+ji7aBRpPuF/vFRukoFJnGyOIufSYoYsrSYy4U4RUg7rqxjyH6ZeJ4Pe?=
 =?us-ascii?Q?s+FnvGnqx7WYGZeBK1fZb16xS/fSUfkTCqAjspzNqXzDRkUkgc6k5Td1lSIc?=
 =?us-ascii?Q?aozZYQ0RYnoJZHT9NlLf+1Tu0xzBzPaBjlRUhpeZPd84hZN5gYwfjO9r6nP6?=
 =?us-ascii?Q?gM+10RxmjTnbptVrvmiFUGmfyzldrdi5uvIBNXPDeCtV5lL4CHFh2gtfvmYn?=
 =?us-ascii?Q?iNSuqgYcSewjG0lVly+coUUDsrId7JLJvfS6mOedlowgB58rdCbEfmmeUnsB?=
 =?us-ascii?Q?KN4zVY5+9DgHyuwfdvGUcTye4dd5nNYw2W+xkOnmT4nNw8i7icaI5g6EqD4z?=
 =?us-ascii?Q?Wq8bWgKYrL7ZUGN50CPX3+YSe3w0oG89PnJzmG/OlD8LoaakU0n4tVVQqcWu?=
 =?us-ascii?Q?SHqyHIIwEDS1R5rQWNpItYiIqEIyMCCIzWH4/IxH2NgCdLeHYRDe9Slily2R?=
 =?us-ascii?Q?tpBSj+o7jHHmxYq8jUqiONhjc+TYzKOjAcacpgnEf8k4Te9kwFQ1/59Q7SEV?=
 =?us-ascii?Q?eVKye5P/IR/x1JzLm7TmveEBorsUZdqvcx6ADPKah3uOduTM89xlZIfUagLn?=
 =?us-ascii?Q?Z+DC2t8KLAZFjt90Iz2w8rD3BCymnDfDEKnFCufZYanRu6cgJk0OzUCqzvhP?=
 =?us-ascii?Q?/+kl/Iox8uHHSB5G2YqU0wbVebZ2rhZ34ooC/oLtzoUXfx47xm//s1JkSVMr?=
 =?us-ascii?Q?FVPZgUgKFqZdNbDtXN0YIq1KbxZo7vX/6f/dGy2WDVsfFGbY3YOX+5NauZXr?=
 =?us-ascii?Q?o2Gjk6fhxk/CZraImZLJIPy59FE8jvMydEJ7/8fsW9DEp39NH0pnm/1ZsOjf?=
 =?us-ascii?Q?3Blgx2rAD724pm+KHgGWQgiEKGB1UQxgKyDZ3I81xiSCkrPwHucK17CSV3TF?=
 =?us-ascii?Q?dz7vVx97FAVlkfceF2m3S6joqlCvv0iLWvVgYimNZhaHjGxEmqEZaDDqqGC2?=
 =?us-ascii?Q?nCW1s1WXeET/VvvTLBOK5d+8BNyMLTdh/ulOTTFTSKgh11H2uMv5d0KtB5Xa?=
 =?us-ascii?Q?SwMQwg3s7T+dU7DgNHyIIMn/Lkww7IwwLLhSGLObVvjeq5AM1D9JMni8m7r0?=
 =?us-ascii?Q?ilHPZHC7Gxgs4vin8LvNfkbSt/P8Ce/YFIWdqQe2K8PqpLK3JiBkElY+lQ3A?=
 =?us-ascii?Q?u8VQiVZjFGq7cQLVosF/PUzM/pd9?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: e04c3312-2e20-43ec-ca51-08df56ca98a2
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:33:45.8630
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR19MB3887

aw_dev_check_sysst() selects the expected system status in check_val
depending on whether the noise gate is enabled
(AW88166_BIT_SYSST_SWS_CHECK vs AW88166_BIT_SYSST_NOSWS_CHECK).
The value read from the SYSST register is then compared against check_val,
and the function returns an error if they don't match.

The error message, however, always prints AW88166_BIT_SYSST_NOSWS_CHECK
as the expected value instead of check_val, so the log is wrong whenever
the two differ.

Fix this discrepancy by printing check_val.

Fixes: 94e412c28e61 ("ASoC: codecs: Add aw88166 amplifier driver")
Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
---
 sound/soc/codecs/aw88166.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
index 92034c90d8d7..89ef6af6cf68 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -205,7 +205,7 @@ static int aw_dev_check_sysst(struct aw_device *aw_dev)
 
 		if ((reg_val & (~AW88166_BIT_SYSST_CHECK_MASK) & check_val) != check_val) {
 			dev_err(aw_dev->dev, "check sysst fail, cnt=%d, reg_val=0x%04x, check:0x%x",
-				i, reg_val, AW88166_BIT_SYSST_NOSWS_CHECK);
+				i, reg_val, check_val);
 			usleep_range(AW88166_2000_US, AW88166_2000_US + 10);
 		} else {
 			return 0;
-- 
2.56.1

