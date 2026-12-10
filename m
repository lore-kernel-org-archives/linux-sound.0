Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913225;
	b=NiYrIH50rNJmsT41Vr28OISFast1Sfosh9S2ar6RnKxte3Z6CGteie0fwpSYo8ne1ZZW
	 buaI9x7tJTt86BNYcfgZAVUWzFdJzOGDug3xdI1jtXktchWziyWSFGFNEQy0hQPI9tYIg
	 l1Zs/XPaEwCJ4m83gEyfY/0/1komJX7BPt7vGNQh3zLcO7ADffaCcoPtVVLbiLA1AYfWm
	 szgjq+zQDmrtDK/MRBRiwYr9SBWD4qQ0pdsdKexDs7hx3tUI+90KY0YqznkkQyFFjRiNV
	 quL1J7ZC/VenXZSi4VAqiOCxhg0UdhYO2sNQZyW4bTEfgzSF0MZTnx7miHPH3gpDr1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913225;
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
	bh=dBX8J6BkMK6gQzl7uw9wFrYfu51exTcgjqtvB1kUGlA=;
	b=bc+Yv69xJRtBEJrO0HKAwQuqGDAUTtEx1NCqziZ8iIw2ihcC1GQnSs/XRVhNZ3zdTGoP
	 TiyXZN1Ni4BSeGfkA2ttb3s40x5A7PwlwbHwu07bnPrg3qx1sCuXvie3mbqV70OHPCy8e
	 yvsHHP+CYpkWDf7XAhZayNKp8Z+x46ay7oSEksQVZfpmVx730shIv05NlBzd2NHcAj4rK
	 rGdIDSCgEgg/UDIIM/qkReYR3a3p8x2PwbErU4eDcr66MTz5O8XCe41HjJY4jQgeYFoed
	 ad7/v1npVLSt9y3+SO1KtrFsaYyZOhjycM0iv6QNgnpFlJMQV4OzrNxpt0Bzjf7nsfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=PNX6CXeY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.9
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011009.outbound.protection.outlook.com [52.103.1.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C88606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=PNX6CXeY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tgo7Cg4pdTII8XLwVUw+9+pJC3rT5GrkF6zxFj2YZmqZwOASsOFpL0wVoWVbhejtsQt2gAmthCpXP5HokKbdS8Ls0U3MRczKs/CPaCAQXHzggwITkypVQw3jpOZOyH6T9ScuWhY1wwFhdJ84heZRIUBnIpIVs+It/iqqRPIhs01HbfGuGaTVSCC891GIIEDZ6ga5gzHx2i6eQZUl03KqHJJ40XXsNZiKVJ21al4V+irqP3uUIQTCNxjMras0W7L+yPwBa5lbxm9pFmIslyv0PKClVgNBptSKNUs1HrlMaUdmmgescGSbxwgWK1bza/FIBhoGxJc+4dO+mcCNH3yWyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dBX8J6BkMK6gQzl7uw9wFrYfu51exTcgjqtvB1kUGlA=;
 b=YjRpdgl24cUHn6PcMfaz8CyhfQhjZL/6ruOh+GCabOTcwT6YzU0/n2Z4npHP9NSv8K4nXndzhFYGA6h6OhcDNCqOArWL75MJDCMJYPHoybxtWr8m8x64nllY/afw5586VOdD0PcCPYhbLRqFfoxrlYh+Bwjfgcb86rtJpN3Tg+Q04EJDD+/hsO7J6L1FpOg3WOf0Yx75fNt3fobyEIEC6xP3Qgf2lCcXZni5k1P8Dv1NhkumfCiCqMPlCyjcpal/+IYhXvaHah2DiFhrNop0s5eI6y3aub8heA188ZvY2YqyukymKJ68pNS9TTIhQHaI0Q7Z+Vcn2OYbVVbffR+Ztw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dBX8J6BkMK6gQzl7uw9wFrYfu51exTcgjqtvB1kUGlA=;
 b=PNX6CXeYAfiT0pz8doOjPpypwu/UvJSVzn/SrW3NjC9TubnKQZYYnBKOpSlIcjvWgDmw7EJkIVDvVSNtbeWwddCGQHpdqdvf+lEo2AKi3lr5OvVZrtOpli7LGCp77VODVN3yPUzuSm/jujd2tsfja8T1xrvt0i9kF1oqDUAFF5jsbo8EToSU9nDrru381qA1K5Fo4jR+6Vs02SmAhn1vLnADNXGHS4rf3h4btI/djIhbxR7DSyVimzaIksg2Ptg8AAir7eMXFslsd6KkeqN1u8nUimDCJy1RFIHRA9YdwzsrhAG/DvB96cC1m/WXObBrAz/E5TUXnVkYUnlyGXwLng==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by MN2PR19MB3887.namprd19.prod.outlook.com (2603:10b6:208:1ee::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 14:33:42 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 14:33:42 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Marco Giunta <marco_giunta@outlook.it>
Subject: [PATCH RESEND 4/6] ASoC: aw88166: check chip ID at probe
Date: Thu, 10 Dec 2026 15:33:19 +0100
Message-ID:
 <SN6PR19MB2303F6B1D332F49886855A68FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2P293CA0015.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::9) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261210143321.36412-4-marco_giunta@outlook.it>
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
X-MS-Office365-Filtering-Correlation-Id: 0eab4985-5e19-401a-9733-08df56ca9693
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|12121999013|15080799012|23021999003|41001999006|8060799015|19110799012|25010399006|51005399006|260925184616899003|24021099003|55001999006|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?aWF8yJ1aW46zVFEbfvMOxJoMmToDO5DeNtq66jscOfuh3fTWqg63rdwoHsHn?=
 =?us-ascii?Q?+rDKlQ/n3MrO7UqlfYcfSim0mbLikaR2b28E0I3AMGDUma9umGgGVipuZo+w?=
 =?us-ascii?Q?PZbcBzHIdQsUiJr92Gx6UeQCovhT2TxSypez1PUcYcpt/s7Zai0rkmTRsheW?=
 =?us-ascii?Q?/EvCp4+MIqhwvzjzyL+IBOXo4bRcY+B/cYlvdeGXRhDA3K9aWOwQucFsI9Qd?=
 =?us-ascii?Q?PgfwFrhmhB82y6oLC6I68/jRE+V5KPe8fBIimMwp6+3i6AbIX6tub4fQDD68?=
 =?us-ascii?Q?FRDcTyeGiO8KuKX/0Ra0wcY0R4rgrG469wrAO26FcsQCSX7FaI+iIm+ugMso?=
 =?us-ascii?Q?I3cClHNEjz8PUKzPtazq0zgbFvXIv7+LkkjH7wXU5hSi9gjOyTgTqHJ8TOXK?=
 =?us-ascii?Q?4N3Gt8VDXor/b5LQVy41ox+u/up2D4bE9L9UkKX7phUR9PqbyybaFNupDWv0?=
 =?us-ascii?Q?sQPmumQ8gheqltfBtttZSIK4nbR+tTcuTpi7iugOoOoMyeTCPdVXpUqoDnPy?=
 =?us-ascii?Q?7krpdOnp0AjYWT3FPQH3eF3DkGk49M698jOEEVDZ/60M8PnOB+N3HEcXkTqq?=
 =?us-ascii?Q?dzTn9CpMIbVeWxarWciH3GbobKPtRIyyGZ7iqj3fLQFYpNkjqXM/9s4ewaO2?=
 =?us-ascii?Q?z3r4ncX0nykDv1PIpuY99aBTuXsDvvQ293QV3jRXFYbzK3wCPfizvnynR0LM?=
 =?us-ascii?Q?wcg1gZkHP86dQj00dA0cHBE4ZrdyTsqkC3jh6f0QQVAjV7p14Xgk5PIh0Wvg?=
 =?us-ascii?Q?ve7Ml6CyjArS+tp+EikGysRT2MpOT8O4SKUf9O3aH8QnnvImwXhbJfo7U7j1?=
 =?us-ascii?Q?XBzdqeFrhB/85/l/fJPWoD3KpFpvVtlJoOxZHb7g8rQOvl+Roa1BVzoCkvgR?=
 =?us-ascii?Q?ue2ZGjvElhieHHqB0CQEDyyMzYTiQUFRYGU5JgqK042Ip9aN3dWkQNyZu5Gn?=
 =?us-ascii?Q?2HLRRLWK6OvhaO/xQHg9peNHd2UCFdk55AEOnWaeH/QsxJVElTItO0zecZgM?=
 =?us-ascii?Q?gRwSC7wDoi/59dY6tu+t6/mWOjthLcuaF2+czpwQr/Qmp823GIKyhcTr49Z1?=
 =?us-ascii?Q?KeJ+ZGUe?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SHT4Xv72za30zAjdMz5LyUHnfnzP2WWQYK3oidyL7xnW2aP82zApcODo8e8y?=
 =?us-ascii?Q?zNqvp5Bq7c/RuOkUiMXIN0CqXUcEpqW6iq56HAI6ubtbS7sbGk3XiQXUnWhh?=
 =?us-ascii?Q?AFFW8iJgQCfkXr/TA3ZgBhZhOybz2e6iM+l7kct8QICMEGuiUpuSBS/DxGjm?=
 =?us-ascii?Q?S1v4SIHHTpZT+aoRmScBttTES+0w1SdTAyxRo/jniRhmE1EnraxdDsEWqfCA?=
 =?us-ascii?Q?aKYHq9mdUH/kzphrWopzedXMWQT1k5M7PchpSQdeHUhT5ojPjk8LORuXGpNK?=
 =?us-ascii?Q?tsPut6AfY25ndZALxQYhE8HvDRqss2ITzjgSGkbnyXwWy31gxM3h+sBAhuL5?=
 =?us-ascii?Q?mZRuFfeNx4ycHg0JvW0qhy9wZ3bX4tuaWCbQzH08ePk1U3RvB/cYJZyRQZzy?=
 =?us-ascii?Q?ilN1PeTgVCYN4ZiBFLITHiZRAFZsTfhoBrldXVERiFICqmZ1L10gtdAA/T5n?=
 =?us-ascii?Q?sSe0BfrXcN5StUiitQXJM/K+D4TZguxTPGMN1xICuWAdE8Fnf6uOZ6uLkt79?=
 =?us-ascii?Q?+S7KtsL59fgW7S1IazmGtDtHIXuAexsC7cM2SZMwH3sWL/KZnMzw7cSO525i?=
 =?us-ascii?Q?Bt9UCeKqqfSzbi0/Tb1cRKu9Cwx2Ft6fZPaCnFwBzhg2SgFsB508PnQV7GlF?=
 =?us-ascii?Q?3K4p99TR/Nya2JOtmc4NZqZUikF5RqT1gl1ayuIZeBLHWM14leYmDmH0dL8j?=
 =?us-ascii?Q?ZuxjyTlBp1jbNY1QoB5t2UXtKEc5YwNg/Ns0XIH7EZYRB3+fC+q1DFRPtoyt?=
 =?us-ascii?Q?e9LCeoMZqbOB424t/CRI/d9uuVB0uCX1XcIN0ndd4yLvH4b0ZtZ8PWAMpQbF?=
 =?us-ascii?Q?qSyJA461KSo+CRlJq9yuBD3FVVGK15Vnq3HNf0to0ogb0td9dybSVIsoCkRQ?=
 =?us-ascii?Q?E81E+m+CMbODkAo+15oxjZu9k+PtyMqO+hmPYSGRtu4kQVEQEIrM7bEzUTNC?=
 =?us-ascii?Q?DEieewVEut9W2nM2HOLdwz10bbyPUI/aJUMsH0TecASGO1E/8RYI5kyW845l?=
 =?us-ascii?Q?jYSqBM2OcFhs3LBjDfObiys3/PfE35b5H+zfXlovJ4BZjeqEBFyfCQo6r6oQ?=
 =?us-ascii?Q?lmnQlxueaLqVG/+QTLlxSgKXY4AMjnGewzn0AYc21cS9o8so5TncVNs3Sezb?=
 =?us-ascii?Q?sVpIxTYPVIAI5T/P1iy1hZC40QuOoPrlD83TxGvuMBiXkcAndBMI+IcELo0h?=
 =?us-ascii?Q?cWsoQUfPF0owTecGIeMVG9Ny1pIsOTmSH4jFNquEl1WkiX234Hup+/kDO7jl?=
 =?us-ascii?Q?whVWlpJHNHjw8cOHI0KLzHfNSF4K8YNOni3ZbLGYfcQj8NOlJYhOzcni0ry9?=
 =?us-ascii?Q?2jtrYMuhAfW3p0IuvsoAXu3+QBT0ucAb4SQr2SZ8ovtn0+LX2qZGS5FGakHH?=
 =?us-ascii?Q?v9TRjs6a8Op6hKYzrAorD3PADHhG?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 0eab4985-5e19-401a-9733-08df56ca9693
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:33:42.3621
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR19MB3887

aw88166_init() reads the chip ID register but never compares the value
with AW88166_CHIP_ID, so probe continues on any device that answers
the read. Reject unknown IDs with -ENXIO, as aw88399 and aw88261 do,
and log the chip ID at debug level when the check passes.

Fixes: 94e412c28e61 ("ASoC: codecs: Add aw88166 amplifier driver")
Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
---
 sound/soc/codecs/aw88166.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
index 5e891bf99bff..92034c90d8d7 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -1734,6 +1734,11 @@ static int aw88166_init(struct aw88166 *aw88166, struct i2c_client *i2c, struct
 		dev_err(&i2c->dev, "%s read chipid error. ret = %d\n", __func__, ret);
 		return ret;
 	}
+	if (chip_id != AW88166_CHIP_ID) {
+		dev_err(&i2c->dev, "unsupported chip ID 0x%04x\n", chip_id);
+		return -ENXIO;
+	}
+	dev_dbg(&i2c->dev, "chip ID 0x%04x\n", chip_id);
 
 	aw_dev = devm_kzalloc_obj(&i2c->dev, *aw_dev);
 	if (!aw_dev)
-- 
2.56.1

