Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796571638;
	b=P/iUigCAIgP/GqFvxqDr137ltIEMvBQtWDQL1dtKoAAi98Tv/p0tFguF7BYAsELJ8J25
	 8Wqoir2vCJu4VogUalOY0OKXIdEz5RqM19MvyHnMvM44p4mkdp/MTHWUGjkAMveOwSFVf
	 Nv4bh7CG1f7IKJUanq7bhI98kWfYUc5skiPwQtzlFH0PGH/Be0lOMCxsHa1yJc7sRyMTJ
	 MSjg8cn5GO44ozZmvMb7imUUuINP5vcofSmEMx988idGeQwGTwNiOyJ+WTjyNIqg62657
	 Jsyd1+kgXQmFtokCJZkIpEEGOQQntD/yrgI1Dhdm+kyLdRBjhmX+hYRYcOSPX3X0Tkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571638;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=5woJ3WPSRJrM7doTjETs/+ElHDu1cdpChgHYfOQgyxw=;
	b=x/EXaVagFKjQeYz6/4wYiGb8WFkt2hT74iYhn6YcyidQNqxOZdPJVujOKzJPIq3Lhjd8
	 3IQnI7f06Wiy+0qUM666GpZaFi/xCxX4Gx6Khi19Qgvc2ARVDLE6DF0cwAMGTADi/rcno
	 74z+AOafs8PSApEObXKy22aKYFeMtFMbDgIRxrJ9qyGUXOY51lOFPpQzeRdH2sVLs+0ft
	 kbf5yOpNRVLmVchFsDSh+/CkuDfeGAiSi3QdvsctvB0v0l6vG2l/LO+3tP7uWsZNuRAi6
	 WNJpv+WRo7c5B8DFpgsyg13LJk4UwlCuF97AsV1F5wfR4fPIIDHpa1YY9G0ZBIroJeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KoChHV6c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.46
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013046.outbound.protection.outlook.com [40.107.201.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864C7606A321;
	Sun,  6 Dec 2026 15:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864C7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KoChHV6c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pA4pMRrFZ46qusZMqgLgB72nLHsu9wVUgsRWRzQ8t6z5LKVmdLvio+2qQ6p6+gHytVEeCSRSQ4pZ+OvEXuPDLDp5oHu7LPBpPgN2w5zDxtTAuPnMBNZLgY7NEB356/OCPwY4UsPILOowJpR9gD1Ct0+x9YrZXdPVc++27koh2UFEIMbf5t3Ia/sGnEdho/6LdX1UdC4NiZsxz9XE61GX+gf72sr/DTE0a/tDfORfnsHxdoktjAt+pmq4/W2l8GK/5EDjfuCPUtNxJ47/4gsogrW405H4W9HIXx8+so5c8MkSgnZp6Jq5g/d7nnTUlpA6O8JmjD8SMj+qXGdWVYEQ8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5woJ3WPSRJrM7doTjETs/+ElHDu1cdpChgHYfOQgyxw=;
 b=hyxWyZTB2K0vrAxxtsUM5+BrcDpwPbx6IMi+zflVG37N62kG2ZVYkXEYfaWPA5onSPN1swb5b62/060XWYCRczrXks6PAiNkNcHZhW62v0HIeDh/s2IIctBoDnhbqFkNXePMA7zhHqsV8HXqxrloFUDBSfWyOHMnp5pNs2BABGwdtOoyVd5cXeEqB2mUcrx5Y7+Agr2jG2cwFGF8o4obAkzUj0hgVvmNJYd4/nm4SYvL6JfINNiyb4EK6IQ3q3k3Omju3APtCPCRw89GJ5fREEvulm35FUv1Z2/wKIM1sJN76povGakNH635vJ+wbFrezb5zFahbT9/VnoR+Lvu1Sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5woJ3WPSRJrM7doTjETs/+ElHDu1cdpChgHYfOQgyxw=;
 b=KoChHV6cd+6HkjHJ6kBwewMTMq1x3PPILtVOXv8M7cLCAbGfM/+B0cmSANFZQ6qotb4EBmMkJFmYK6M7ILh9fgkXG98bXSMIWTkSTZc8nxeIBMxmuWD5dwKVj96o1VTvpn/R1fJq3AbFhnBjX5VooNXANml3HaJTc10lQ249RhHVHe7ucQQ0SiQ1i1BAibjwOeN7qYfkgdvZ2wlwlsAgYUhSsU8lYpUnScJCj4tXCcF3JHUZV/1S3UwYyDA52IdHX657yCzjyaRBw7potWYPyb8RBRPHg0GMt37GNMiQOUHz9SegRtllp5MIstU6zF0qdcmGbeA9x5Nl57fjGJ5ukg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DM4PR12MB5748.namprd12.prod.outlook.com (2603:10b6:8:5f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 15:40:31 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 15:40:31 +0000
Date: Sun, 6 Dec 2026 16:40:26 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Shih-Yuan Lee <fourdollars@debian.org>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 0/2] ALSA: hda/cs420x: MacBook8,1 speakers and headset
 mic
Message-ID: <axWB6npg0lnaDzOW@macbook>
References: <20261201153214.25157-1-fourdollars@debian.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201153214.25157-1-fourdollars@debian.org>
X-ClientProxiedBy: MI3PEPF00007535.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4c7) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DM4PR12MB5748:EE_
X-MS-Office365-Filtering-Correlation-Id: 970f4338-82e6-4576-37c4-08df53af424e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021135927099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	DRyH6pcEPlN27ct8ihna6s3i5h1eMxDSCvnAc7yeZ9IM2UahfsSmhdp1A1hSGKMORyopjyLCzMY8tcqmZeV8vt4CKc3Z7S46z+I/J2hgJZ6oThklUU+uFeqH6oo+jwVSkQfvjWRp/mgkcnEL/hyiHEpzZ671RKV9MZHunA/94GPebpE7WbloxHngLPlkRyRQ988FuJrNesJwzUgMLcPiBmc8811hQHG9ORfJPe+0FvmG1gSjApclheWnXYGNpU2ErNIKDVajzFe1YPGrJqmd94eOElJzSi0xoJcltVOlH4U4bg1ASfYil/jNU0p9MnpKe+yPj8XXafFz15hhampPcNW21BHLaO0e1QwGrBuJb7+eGn9gTCy4lxqZh+bwTT9lnsqRTelH8y9LbL8onZCEnSjlbTJtaYnvImvmXgGt4pN0CSbkQ95B9aj7ABn2cjm7aOg/68FRJo6d9+5dEfm6bsR7MllwLIkUHNlnR8dfnCG0sNI6NhXCOA9msCUiXz0Br5JiagHjEqhDg7RRNmVi/mCGaIdTWalJT9uTEc21kBZOWxOceIC/coiy+vhqPR1chEPBz2gC5IoGCSoJOnNGPtNUx+E566QxK971jqeRGNu3jph8cmiUUC28ASMN4pWzYnKJ8huLlCoqDYydVKAUz8uc+C1acbGKRtGcUX4Rc/k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LV/IF9BDyslQsdAS6YYVZxGHxIB+e7+k0DmfwUIz6Ouy105QF1IS/mm8bqUC?=
 =?us-ascii?Q?4so99ZI2onUt592Ev5Pos6+cE+fonvwx6hJMrmr/tLU4H7xKeJPstUx2DQKS?=
 =?us-ascii?Q?evcXcMzH7rYTXp7ovS3LCaz9sHh69aKnh87mcoi8QmOAP+R9IaA6TKt+1+WE?=
 =?us-ascii?Q?Ypxj8ng4pewAFGll66k8ajWd1pkPL+DL0OchfwxudIihT/zsnWyJgpRQCgV/?=
 =?us-ascii?Q?WM2r5cciuYkago0QLOv7/DI8s4CIn38GZRSu7Abs/YQ2aj4Az4Mm+jzT7Ywf?=
 =?us-ascii?Q?1mMm6p57nQNsq2JVyNU1ODu+aw/sqtuFhePtwHznYvVhb9VXnMqjp9InVCYX?=
 =?us-ascii?Q?4wDzeKYymZulvgNiTZKVDe8qVhgzIa5A4hwKDdOZlulD0AwhNzfyUv7dBby3?=
 =?us-ascii?Q?/LUuQH6YwBltcGoS+6WG1vizdWttz+iIZ9gUm+UmCsaguHmJuRjuHh98Bmlh?=
 =?us-ascii?Q?XBr8phDqaQ9kN1l68/b9lPBMRXd8RfHziw+zWiXUNe94T702KzXx2HoSa06G?=
 =?us-ascii?Q?DS5OlMeYAV+CoAo7UY8tnqm0FpylxKzOYIs7gejWkoGClcDTdwpeNuAE58tM?=
 =?us-ascii?Q?AMO0DC9XIZ6Z1N0pdCTSotzpepMntfNQ999rrNMtDxsCaViqCU1t2U2/LzdR?=
 =?us-ascii?Q?HWn+bWS7oxvkzAd9r92ZGlJHZ5pzqanjBZbaj0j00R+2IxylaQxXL0LJPrm0?=
 =?us-ascii?Q?Ql1oKQAW7yM9U0rguge+ZVPCNbuvnPeKw1VutpZ0I7olFypSaIbxAbgGkkYg?=
 =?us-ascii?Q?iJNkqlHqm23cFPuhrspjU3dK+ST/SeoQUdWxVsFqlcm2EBbArvHRLgQLe+cg?=
 =?us-ascii?Q?YjggrB8wnIcwagbDJTz7yc7jKGzEIRVLPq5WyyEW9/ZmM3mBWRS4Pzy4WwQH?=
 =?us-ascii?Q?IDxPnMykVN8ptdkX5q11/gvElyqllqtnudn99Xr6U7UvhMJ303m81RAlx33s?=
 =?us-ascii?Q?+WVuOVovnbR/7NV7nHnY8I98GmNUW+z6yChU4TJYkdfWeY/g8Ug+OXw0Ftvi?=
 =?us-ascii?Q?cS7bxnlPz68iFCP8xbu1lzU8dKQ4PHo5ELvWCkJ9IzTS6Z+V07EvPhKcA3ik?=
 =?us-ascii?Q?Qh074wGXqq7f7R9yt7P0kxWncycCU5rtgvGX6lUSwvBBUd1ophr0pwFHU8u3?=
 =?us-ascii?Q?UDmVRiQ7MUMaK95JVKjV7d8I7NXteq92hFlQmGdYGbaqomKNt9Iz9bFsErYq?=
 =?us-ascii?Q?DrHEz75jtVq6TgpVXtNDQRD44Tk/rehJGAypMWB7x8wDIiH4pda67iCa+2iD?=
 =?us-ascii?Q?HWRgaRfIWiXGBdl5AbskOOnlGacmnXDoBcr0LAcdAQxPGeW49ZDzhKDATj8I?=
 =?us-ascii?Q?/WVc37BrsFi/mwax2yocVgQ8CsME373MvUofymOJK2F8gL6mkmOpEkLO2ci1?=
 =?us-ascii?Q?ZloQmY+GWtTBNZeBNT1ckXLNS5I2/loK8DkJy7DqxJGYROa1dU/hH27Kj5B7?=
 =?us-ascii?Q?wiJy9wTjxgP76fpnswwRyVX6dZ3feX7CR9QRUEUyI8UoENdDW5y5NQ00BpjE?=
 =?us-ascii?Q?vU8xZ4XlWFs0F8s2j6vFxdk/cerPMccbJWqlsC2bWI78jaYPFTYYn7+qjmGu?=
 =?us-ascii?Q?mKA15v5VINShtFYGbUEhBdkbjULn5BOcpIXDtqZq8VUtU5G4kG34q6gr+Wk4?=
 =?us-ascii?Q?XfA+dFGPBxpn++R46BNj2/r63auw/a4Aa+U9VgM4/ZpuIC2Fw98ld/zieohg?=
 =?us-ascii?Q?A/6r/hOsgF9mAwzTAW5EoqwAnuFQ+KF/z9Ww4MlA530qMJ0r?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 970f4338-82e6-4576-37c4-08df53af424e
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 15:40:31.2823
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Eu0a1g/ympWD8STr4E1HZmbzu1Smi0cIiZ8iL1+JRebyhOzOL8wVPZeifddFR7bAs1uZWE+xjCPBOvtImRAmbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5748

Hi Shih-Yuan,

On Tue, Dec 01, 2026 at 11:32:11PM +0800, Shih-Yuan Lee wrote:
> This series adds audio support for the 12-inch MacBook (MacBook8,1,
> codec SSID 106b:6400, Cirrus Logic CS4208), which currently has no
> working internal speakers or headset microphone on mainline.
> 
> Patch 1 adds a CS4208_MB81 fixup for the four MAX98357B TDM speaker
> amplifiers (digital pin 0x1d / converter 0x0a, enabled via GPIO0), with
> a { FL, FR, NA, NA } channel map and GPIO0 automute on headphone
> plug/unplug.
> 
> Patch 2 adds 4-pole TRRS headset mic support.  Pin 0x18 has no
> mechanical jack sense, so CTIA/OMTP/3-pole polarity is detected with the
> CS4208 HS3/HS4 impedance detector and routed via NID 0x24 CIR 0x1a.

Thanks for working on this, I've just resurrected an old MacBook8,1
(Retina 12-inch, Early 2015, Core M-5Y31, CS4208), and with this series
applied audio finally works on it: internal speakers, headphones and the
headset mic.

About the lock inversion reported by sashiko, I applied the following on
top of the series, which is basically what you described in your reply
to the review: take the runtime PM reference before gpio_mutex, so the
ordering is always runtime PM -> gpio_mutex (like coef_mutex_lock() in
the Realtek driver):

diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/cs420x.c
index cee743d7ac47e..95c99aeb4d24c 100644
--- a/sound/hda/codecs/cirrus/cs420x.c
+++ b/sound/hda/codecs/cirrus/cs420x.c
@@ -186,6 +186,13 @@ static bool cs4208_mb81_update_gpio(struct hda_codec *codec, bool write_mask)
 	struct cs4208_mb81_data *mb81 = spec->mb81;
 	bool hp_present;
 
+	/*
+	 * Pin runtime PM before taking gpio_mutex: the verbs below may
+	 * otherwise resume the codec, and cs_init() on resume takes
+	 * gpio_mutex again.  Keeps the order runtime PM -> gpio_mutex.
+	 */
+	CLASS(snd_hda_power_pm, pm)(codec);
+
 	mutex_lock(&mb81->gpio_mutex);
 	hp_present = cs4208_mb81_hp_present(codec);
 	spec->gpio_data = hp_present ?

With this everything works for me. If it makes sense feel free to fold
it into your v2 and add my:

Tested-by: Andrea Righi <arighi@nvidia.com>

Thanks,
-Andrea
