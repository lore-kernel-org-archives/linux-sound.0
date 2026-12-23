Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798006551;
	b=Y4ZyJugHDSUy0dK4MRhMyRETUawAyR6+1WELEctvKeVXrwLIAUSqLVRA77LlVnrIX8v+
	 5svWttm0BA6TvoK5sA5EW4oad01w60ipPTHRJGZ8y/ywlVBMY29uyTbdDnBCluDXgue8z
	 RrEptDcJc4Q7SYZH7J0Vqo1vzTa21mNt2lvjHdW+GImVCoXDGptfayl9cbm7EOkabxZzb
	 OOfo2jI/xDt9k+763r7y7kXjVlnc/2td+DIKWDAl1ZSLeca0c0R++5277hSVPWLfrJi0w
	 jomI3pcOKevdsGZFhaQrjX1zosIqaNt+r+DPVgZFFhbJ1J2y6Gif1CStwS9nm1C5kQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006551;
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
	bh=s4vaNIe7vStnlH8nno6Dn2lMaJhpb1y97+aAxdb2ITs=;
	b=TF3InETENGsuKhQ+rbKR+t2NCY7Q+XHbBtp3oOc5hCPh5YsTQVldQYt41aSRk9HLgbNR
	 G9zy3UuArEEqBqWjTrCyyeqj3aLvogvbikaDpDjr/4FKZ2RoOXaixp3RI7W87wU0US4zv
	 VLJ1NG4xss3pQHcY08MRBSjv2P7IpWKhMonqnxymKlKqo/2VDyhoTpThzyygRs8pYGYcC
	 IAuOHXo6xRwMZJn/XVqF1rTt4GgcuHxdwULRVd+wxQwCcr1AOMTHNdws+GeqZMJ70TeAR
	 2kaDt/3BEGQz/BfSu3gaYZnWV8Udu6L/j8R6ivfS5Kp6rjmxI4T4/sHejKTI0v0fk/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WokRbNVB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.2
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013002.outbound.protection.outlook.com [52.101.72.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCA8606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 06:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WokRbNVB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oVJF12a10rIPk9y1RSW3Bm6pCvudfZXLiktNg16swYx6qthf0X9DOnu8ELnr8MCQLVIx57HTJNdKj77DBLJtj+y7r6m65+GFmltWck61WtGwySHKCb5kht4AX3ROqhn3P++7rbEbkKbViJN24I9B4yzPI3+b2XbG8ZBpM5kx0PWLN+3buTFPxH95aprJi7uwBxs0QvathxzVUOJBzXlV+lDxeeODkMmDdubzPPWHOU/bMtZriayI9vblXFlr5sh2yjF5dKnYB7Si0XJ13TxI+34gUJkeUYOFMsNUN9myyAKWlReJtkXRQDoIhv1xnl6ylREtjIy6IzuE2+CSUvpVRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s4vaNIe7vStnlH8nno6Dn2lMaJhpb1y97+aAxdb2ITs=;
 b=hNpEXmCD8VIZfUI8ZZjBH3yh7nluH2HqKXpPWUt3xU4FAPm6Gcv4qU0GSXIFMnUjEz1iZBWELBCUojlNLrBfAAfm+PfkmT53E1FzHmeCMjV8fgMJWoQ/Rl76sPvJLNmYAXWUftZCkeH/QN6tRkhTYTksGomKpIRCIMNr5+RCs/BZ0O4V0pO5AFtJwral8495sUrrWI3wnvsRhnUYSNapB2oJSV7QIsv1WL2xiZqsCSe0f5rzYpYOxhh1pgGh+1i4SGaUkYuOnZB5ciphr2tcH7s/Jvwoz4X6r0chaLkCqM6Bo45maH6Da4TJ9sWFpLSFboWe+f41EbpWw0vrOuFuEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s4vaNIe7vStnlH8nno6Dn2lMaJhpb1y97+aAxdb2ITs=;
 b=WokRbNVBRU8ePIPVRnCCIMkGzrT2trpbQnCONROUfwegziuPWRh+pKDGtgxCKZXlFFBvfqObGxhBy4UD0niGzdiB6MJfQwfuyCJJEcrSMBsOlsCpZAgBCqX6zwe7pXAXASpi9zKWpvglRPRzdT1UzsvJ5BwPlD+ZjphQbD/iRF5y9c7Dnvfqu+4KfNAB8ZgggOIk12UR53YpV5/LiSMHbNUjFVGeK3Yfy4rLG/uWCr9O3YgXCxOXWQZo8HH0JTen0y95AQmXdhD/xaFarqkPS9tumamp+c3UIKlBFJFdgfR/aBM/M8VdKXTNaWO78oA8kwrpuNTlzrMFar/OfAoAAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by PA4PR04MB7616.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 06:15:48 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 06:15:47 +0000
From: shengjiu.wang@oss.nxp.com
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Varka Bhadram <varkabhadram@gmail.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH v2] ASoC: fsl_asrc_dma: Cancel Front-End DMA on Back-End prep failure
Date: Wed, 23 Dec 2026 14:17:28 +0800
Message-Id: <20261223061729.4011497-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI6PR03CA0013.apcprd03.prod.outlook.com
 (2603:1096:4:285::10) To PAXPR04MB9351.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|PA4PR04MB7616:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7f75dac3-25b3-40ae-8d6c-e29af853c7c4
request-id: 8cfac7c0-111b-4103-a94c-08df60bc2f56
X-MS-Office365-Filtering-Correlation-Id: 8cfac7c0-111b-4103-a94c-08df60bc2f56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|376014|7416014|18002099003|921020|261022075727099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	SlMX3rQcyFi/+mdhUySHPz7q8kHYEelCE/6ThYebwXZoUgG/JOE3UwfuelHQp5WrtHeQ8WVwZHrEh8bMPps6U7fAvIhNHiD95E3cSlw17KdTsdJCgPcIQXSKBpm7l9mn9Zgpe7MT8Jp5M3YlGhVpAiU6QkV/Us17k4A7AplrdGih7CWSp/6CRWmo903ewdwT2eq0B1iO9QINqgoLrtE9IncxVtwnrB768VA5ecK0wqsFJJIVaQQaeyWXy01Fj8sMbMJnwrWZYFPlZ2jVgpUHsCAzVWtda8EZzBaPXugMrBk0i2rCUMvFf9w5s8tTcj7dlB+H9k0f+l/IITXrreBxOKbhkpqf1jMVhRZeKDvAPXB1o9Tg5YBiej2jaQWwGkfPk4EhDZtn6r+MqGU7AgKhx+4HFz703BRY2dqa7F1ohqzHLv1y5faGWGAqNw/4VvkoRxe9/Eh0sHowfsbe/pZ13Nnw1JRw/U8KahrcPrRpWPEO9w167PuUEBSlOwZifV7qY8mUh0UV+mwftANn5mvOyVEjnv+FzE0vQRCcNgpmVqbz2tv2xM4rr2lBTsCmfeJ+0FrujTbyFH5Y5aPmgqfO6EngcCNjlnNyM9FXiHkwynQSqWfEhj6FiKXan3MoJQFq0Do5QBVSEN8pffFksfclGG+pZH6OLhZKN4Fqdp1Qc3xqKzZfe/0J1dO0wyQ74McoQvqvmDa7z1noZsm0BeamXg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(376014)(7416014)(18002099003)(921020)(261022075727099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nLaxIP+jlV6u7+ovxgqVSeSKc+RoVVLn3h7kU+tWG5NJwT2ud/Eu8odUbRAm?=
 =?us-ascii?Q?Urthc4mr7FuZLPDbS2wfS3Sz1mTH0jiVc26xZPtabQW09dLJ/vtIbbq2NxFC?=
 =?us-ascii?Q?7w+quR4xf68A8i77uHp3c/RVU4pPm2vW7a1YNjRJ3eM1/u0DuujqTqYPEaxF?=
 =?us-ascii?Q?NYKXEhIrFbnNCefYX2o3Po7qnLn4WJOc0tjAlONLQYar6GIbvFF0FxcLoycR?=
 =?us-ascii?Q?SYkqFWOoe4M9r/iSBgzpPOsx/NY6fOSXpd8wtkVQDoO77yQBG4O77ibgasSC?=
 =?us-ascii?Q?+e45QEcu63oLKDwFlzXAXd8RIsXVj1xvcPxQ4G4KWjtqPJ1gcJmz2rJ94ytD?=
 =?us-ascii?Q?UgG442DTBllLalTYHeoeAMA1+KIB2NvZsE1Xq9Jz54BqXh8jgOVgYH18nIdV?=
 =?us-ascii?Q?ZZbkTwCdQpCH0/joQkPW1m1DDFilkYrZveFvEHBX1yu5kWr+HgBEJOi1dmjA?=
 =?us-ascii?Q?9NmB29Ye6COVGL0s5/HelxB+HHPUxJIN/RZFoPiF1x7TBPMuC5sn8RJo1pk1?=
 =?us-ascii?Q?/df7wmmp6iVKTbj+S3Pe8+JS+PpknoLpPVOFMiz/vEObZeeJtLhEPLxGWRRq?=
 =?us-ascii?Q?z+HBFqrQ5rcVVjJAa+iUv+VhmDaJmLhtNHzv+svaREXVHEkFkU8z++FrA/Bn?=
 =?us-ascii?Q?ebVbXm58J2Bh7j0jAb1Li6jgupHJ2Ng2MsLB4HvxaSzVCOe4nH300HXNgVzU?=
 =?us-ascii?Q?8uFXDKrmMSpFy/2srnwAeckqcH3la7O424mN7cb3gwa9S1QUjdMAQj2OiCXV?=
 =?us-ascii?Q?UIf7Mtb9+QpdV62z2bTYurX9aOldhjr9nTeI+VX2XtZocvzSPKXAKMCSxJhQ?=
 =?us-ascii?Q?M0jfQjdvDUc1dx9+hW6u12PRPjtOWFVdcZmqbb1E8QT7a6PL8aFaJTbkhrAM?=
 =?us-ascii?Q?OVh36hTVND0Ls9g7MrgDSqWOSejZiyGGz0vOiVep80tizCleL5ADaSEOKMd5?=
 =?us-ascii?Q?Wl+fptgx4/kDHSqx73iEGP97xpuL1GDsdfcKuiW5afdYYwuSNUzylU8jLIOg?=
 =?us-ascii?Q?QGd+2qwTlNeSacD6tm+FBSTTtJy+sa5mXCGBeQUWTkOuyvLvozGNLdxU3IP0?=
 =?us-ascii?Q?wXSh1YhWZihjZWIvnEBoioN/1qauoHwt43qMdrDwUsniliPURIMIacBoyvwR?=
 =?us-ascii?Q?cfe5QC+GA/W/owEpkgphwxI3xDhaYBy6fO6GP/a9La9Q1ko9HB5svzfYC3qI?=
 =?us-ascii?Q?6kdmjoJ16Ez7j8+HDna5PKdldSwNYmyx/055Fcx1rUDjXYJ1HQAR3pD/zong?=
 =?us-ascii?Q?WkpBkI9cmxND9X3dTC/thb2/fyqNyFypUL6fBPIjKrAsnhXRzCLzQ46v2fSm?=
 =?us-ascii?Q?2Z2e0J+NwHnMJpHY8CC+vUPCjzDJiLEB5cGSFQbDPT/zuGtLjlS4Sj8riUCM?=
 =?us-ascii?Q?1VY7mcen2AjWARgSCAjmVzYc5W+f7ZkB6EdSpNTOjSJ498qT89O8XgrhDKzR?=
 =?us-ascii?Q?iyGwcxamv7YZ/Whqgxz2YbgIPtBRw0tE1qXn7oyB4wMtWh8RArI1CjlM9ydO?=
 =?us-ascii?Q?U+07+bSRe/m4+AHh1kEigg63+G0yu0BxLWF7dvM4OvhToJvCkN4oiKHAe2UU?=
 =?us-ascii?Q?zKPWEDnxJuJ8sJLELtHn/c633pWjz3z85v79pXSQpJEJFqqERBd4eqJwtmMe?=
 =?us-ascii?Q?DRJUvVeiB2L+UY3+8zNXKHbrPYBkRJHYlgYRdMF59EKUAodsKWy/2AC8USrF?=
 =?us-ascii?Q?gAtEfKigknQgcUWiI4kW3Wxvh5MOi9zWfPTccA5c6H0at0qmfaCPnY4dNepd?=
 =?us-ascii?Q?o4EWzyGwhrOe3E0Btm+3sJloawmPMKF39fNoMCoHmtfHA6o0/YMF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cfac7c0-111b-4103-a94c-08df60bc2f56
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:15:47.8719
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g6lTsVGVTEobvkBV5rC1OsDcvYYpeQ1BJw1Gx8c3ImijDczXnqliIGNUa89p4QoRHhWAJQmziw9HCPRmET+M2+ftkzpBIMmpwtugRxQ5K3dDgF4ALQeC8JLrbGWSn0Yf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7616

From: Shengjiu Wang <shengjiu.wang@nxp.com>

The Front-End cyclic descriptor is submitted before the Back-End
descriptor is prepared. If Back-End preparation fails when starting
linked PCM streams, ALSA does not undo the failed stream, and ASoC
skips the failed component during trigger rollback. The Front-End
descriptor remains queued and a subsequent START can issue it instead
of the newly submitted descriptor.

Terminate the Front-End DMA asynchronously and clear its descriptor
pointer before returning -ENOMEM. Use asynchronous termination because
trigger callbacks may run in atomic context.

Fixes: 3117bb3109dc ("ASoC: fsl_asrc: Add ASRC ASoC CPU DAI and platform drivers")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
Changes in v2:
  - Narrow the fix to Back-End cyclic DMA preparation failure: terminate
    the already-submitted Front-End descriptor, clear its pointer and
    return the original -ENOMEM.
  - Drop the dmaengine_submit() error checks and descriptor-pointer
    clearing after successful submissions.
  - Remove dma_cleanup_pending, the -EBUSY restart guard, and the
    prepare/sync_stop callbacks. Leave fsl_asrc_common.h unchanged.
  - Clarify the linked-stream failure path in the commit description.
    Keep broader DMA restart synchronization and pause/resume recovery
    outside this patch.

 sound/soc/fsl/fsl_asrc_dma.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/fsl/fsl_asrc_dma.c b/sound/soc/fsl/fsl_asrc_dma.c
index 6e53f4c5af28..a562b6901dd4 100644
--- a/sound/soc/fsl/fsl_asrc_dma.c
+++ b/sound/soc/fsl/fsl_asrc_dma.c
@@ -85,6 +85,8 @@ static int fsl_asrc_dma_prepare_and_submit(struct snd_pcm_substream *substream,
 			pair->dma_chan[dir], 0xffff, 64, 64, DMA_DEV_TO_DEV, 0);
 	if (!pair->desc[dir]) {
 		dev_err(dev, "failed to prepare slave DMA for Back-End\n");
+		dmaengine_terminate_async(pair->dma_chan[!dir]);
+		pair->desc[!dir] = NULL;
 		return -ENOMEM;
 	}
 
-- 
2.34.1

