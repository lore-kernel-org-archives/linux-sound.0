Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797559468;
	b=ghNLdmHCPjG08y0aqwUtkvL5fhHgd+3nL4q9WlEAe/a4k9x0jp/fziYZDq6Vsj6XgBN5
	 6YPm4PbmwKnUoaxDYHbk0PHc3jC4Q2D9kbrAyvAFqxqrnGLosUN7iWKffIe/ARoRVL5Gn
	 bUSp906qFz97rGkf2QLR0NqL0cb2MxDuzpwoCJyRlS9NaK2oPNOUbrFhc5bGdmYdvoGEP
	 QIiFJJAOVqF3pJtK47VAKTidSkCdsdJfDWLjHojgqtTuzAuhneJkYGaXhJRx73IZymZJ6
	 zRho0rOKUAwKQxU40T8gsUL6uRoaiNkyF5HCqqORKIciwdgwJXg4Tq3ZWeqaGlejL1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559468;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=WIPdFBwuqm7uY+Fa3Qyciy77R+7Tb80BxRIzl+NxNcg=;
	b=lHSx7gkj9BBqB0/GWeSJ040kC0v9f5+DKYfWIhLIeHab7HEf4qYaPjFJllrB0DziMI7F
	 CCDbhuc820bZAWTxOpw74b30EAO7QoivKg98JwJ0Iw2gV9sXQ1JKc2BnTrPlBvN+Ec6kS
	 3pojPilVETEzqF5SdJsvGZ9tXf56fZCRikFlijjXoWuU4g+/D0Exhnanj2M7mLUfh1uzt
	 jy/VIdntfCbQpdP8AuJL/223/w1OAmuvwMRiH6SH/sUE1bB2JfIzoTl3tSulfZQDrOVfo
	 JitkSa0LzXLrNWPoSAC7q1TFcrna9VfEJD8Eqzo0Y/hW2zrjMu/6PmwBXrRK2iyfmBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fqmCjHBS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.38
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012038.outbound.protection.outlook.com [52.101.48.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749F4606A32D;
	Fri, 18 Dec 2026 02:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 749F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fqmCjHBS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iNrX1VH16XG4IiMoBHla4vvAlkNoEOCTkHJDrdXJVWfjubb+hKxB8fCGjmULKdWs2kotBNKWagUfhxAGERYQtcUrg7Ui7g7JV6UXCNgzt12GQYIkX3+NapjGdm9Ebi4jvCb52n7n1EKVzjyrK5nnRwPjxD3QE6FvYoee9KTzR9fVralzvOdPCKA76rzauF1QCrRkGB2/Y2Y3RNF+1B4k0UpCxDn3R2W/070ThjX1P12eiEd1gIa8KklBtuY26OY9oQdrii24u9ajA9lxy1/HWk09xh9YP2N+N5jwouXdAMn7kn2iOrwxuOfQ0tIHRouosFIZuEHf/P4n+cugQ4B3GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WIPdFBwuqm7uY+Fa3Qyciy77R+7Tb80BxRIzl+NxNcg=;
 b=hDQfG3g4czCS7XZrajkYtpoQwAUoYyznPCkFg0IQPBLBIjLz8AVx0Rx6yLCKtarx5A1I7Vx0jyoRRHaK3rTdTdz1D0rasaeWJWt2NMYf8cELBQ2A3VuBng4RbUzlCUl0zodwkN99+v1rp5LwQoedRVwyiTt5zdvnWgWT6IaVKq7IhT7wAX8qtiviJwsttQmTXC28BlgNIdxsJoBDhJwxVdrVaUIqSJz39lomyxE6ZXmztarr3tU3jiC7c/Gc60nkwkG9sCJ5m9tego0vZ7zsJaKDgWx0ZQ2jh/mGf1e9UYSgwpJ66X+qQj6xYsZIuEGh5+xFZO8OBnLczmd7M6Hp/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WIPdFBwuqm7uY+Fa3Qyciy77R+7Tb80BxRIzl+NxNcg=;
 b=fqmCjHBS1zvQkGFg2HLqDGYlUBvWkV0rgqlhiRkhyvrzIXsoa9MFFwsMSUAoHk2t7fOcYO9EmiDOZ1K1J4s0orhBamtgb0yKo+N5e3Vm8Yi3ZqUnBC7azfxQy2ahFXpbExTKq/gHK+89VBOe9t6/Zskp7h6eBivu/D1afb2l3zPgsfuQv8dorQXxeaO9Tp3Wmv/cfXz0/dg9sHuYQDxrNTcQb51yBLKkfNu0kLWo9/tssi/RvZjvPaeU4NZOYDtoiEVWfsDhXRnCf/3zmM94zLU6XIa9akvqG2JVtFlGwi+JfMaoP+2PKu8c7+qywXwnfl1oEaNd4b2b5qMOiYOrMg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by LV5PR12MB9825.namprd12.prod.outlook.com (2603:10b6:408:2ff::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 02:04:25 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 02:04:25 +0000
From: David Cemin <dcemin@nvidia.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: hda/acpi: use pm_ptr() for the PM ops
Date: Thu, 17 Dec 2026 18:04:21 -0800
Message-ID: <20261218020421.1222880-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR17CA0027.namprd17.prod.outlook.com
 (2603:10b6:a03:167::36) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|LV5PR12MB9825:EE_
X-MS-Office365-Filtering-Correlation-Id: f3199bd4-7399-4fa7-5e20-08df5cab3d60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|5023799004|11063799006|56012099006|18002099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dgLS3sGpuh7XKskD2Bcz7t3Zc9TR1Ucz6o77OZpsZTZbtlHvY2n6jv9gITGG1XTUQ796q7J77j30tpgQB4nls87nCy1PuUlNwBGKxB90mSWR9+6JL06sO0h+KCf8+Ae+jN7x4m+vN/Jw7GqO3M10XbgYh0C3KVruEOJWVCq4YneeYcKebXgUswWCkMa5t68mvXfaNF62LR1CDpc46gIlJRTrsXR7nU8WdPByttHk1UhGUMhtHXYLq4zkKsXQud0m8+Jh01mJ21Itnv+Jze5SV2R330dSgnTZjmKYu0cANBDWkf+NZRhAumjUYvRpOeW96uJcIfJljVa2xP6KcCpdkc1LDNfZkyDrvMSemuxbQf/swIviDdeVPVLSiJXKQCQW9VqqrrCYSbloeLkDREp23t6h1BaaMSEpGCzQZ82vq1bGD9roTlYF2H1vHE2+YrPAcWGUmimi4QLMjRLzTPQn/Yt0qDBbFfZ6EvJGVPrlR8G93/5/tpXYbkq9a6MVr+4I5rnZem9JfMeKe3IY+kVfrQ1rlRzbt674FAdRZZA5mA3d9AqGWEmBJP2m3aj7CE6t2eC4ZiXBbz3yfBWERlhJiVn1yZ08gDFKHX1pGZ2RsHArqPFJ7vcoInymGVSKcw57IJtOh3SdG+2krZFoEs6aISI0Jl9VrfaIyhETKnoBpZ4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(5023799004)(11063799006)(56012099006)(18002099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WFnBQrUp7MenlS6uf0maMZk7e3zlDrr3NVFj70+AzB0wPQIcxZ4hi7zdOAFe?=
 =?us-ascii?Q?uZUVgFsXAE4BdrpB1GMh6pq0M+MTNkXEmzbKJdBtTxhQilPWInbYnUOttBMr?=
 =?us-ascii?Q?V+WU8TFfyIcp66W/uNdEVE4zB4HYbgkC1VAMGtwgmeRd5vmeF7/KtrLnSxs/?=
 =?us-ascii?Q?WWy0igENfkyin4ikeZ+wJxjtgy9NXC4GKuGUFK8EIEzrrBBcATptDrVOb3vP?=
 =?us-ascii?Q?cZ/qXTuGkxM2V2lLRqd0HAC5ZuhTnARH+gGtemZTFmOsasYa9ucCEYvTN1cN?=
 =?us-ascii?Q?wSy/Dl5p2/1dpRLOD8o8Q5Vv3VYv9kCftooanZQS/O7xNqbl0r23ImfPTb8z?=
 =?us-ascii?Q?oRA1BFLnhZ8UWNBsuXVyz2tFjBRh4FSqg4qSkdASNVca8RBa29MM6PKP20u+?=
 =?us-ascii?Q?/z0kxGu6ZqLCzNMT0BVdEZJjQSW5+gC+9w/B9Gj/WNl8y+D7dHgjIAqDaQoQ?=
 =?us-ascii?Q?UlBDoA8KOX5y3CL7rqbj/0kHa/OqiYTf0qUorl/t1dvAfg435ZMSGgaBAnbn?=
 =?us-ascii?Q?k10dLFnPGzL1tr0J3iDNMc1wRUKwJ/YGVXr1b6yA8Gp9gCqqh1QVeA0s7nHH?=
 =?us-ascii?Q?vWpMbKZPgV4CsIPIpSwfyHLRGP6czybJLOTeP8ksq6OOd28mw16wDML3qvaE?=
 =?us-ascii?Q?YvzjSNd33nTYtYiMrpXZYw63V3UZDEx+1gxcD12IPxONI0Eal8WdflLWXl2N?=
 =?us-ascii?Q?uRjskUzBXJFRxZJu3nrZUu1saaKTmgjHOJcWXtcPRBXTuU47Rrz7aOqAU7FL?=
 =?us-ascii?Q?T22ZNlU0V2Q3onP53jdAPZAHPR/zJE5z9ZjPzxywm5v8AFK8B8Vzt+a2/hSL?=
 =?us-ascii?Q?uKGueYffxT2u/FUrgfZ0/0juhO2eyAenKVHPWH2e/xiYfLHwVc31lqnEHEVa?=
 =?us-ascii?Q?Lg23UgmiSF1gaHvPORK5WPHL1WDNzRYDaefad405JOy196hWEtR4SIfBLzyp?=
 =?us-ascii?Q?PuNW2nUB5Otw9LmPW64RHKFAri/wwuAGh61itoFu/Ff5tRXJP64SOt1cY3/e?=
 =?us-ascii?Q?zCUcpmzkY3WpNipytjpz2qNx7lSuh6BDz13UGWQnYCKCKAL5FgcplANIi0o+?=
 =?us-ascii?Q?9+saWqPVZrt1JyB0iReKqwkqSNqz+wYXFYmmH6ydApaK1D+/BZCw0cAkiPyd?=
 =?us-ascii?Q?4Ka1CYaUMBGI0YyusvVs+/QpQYtokfexJHwiUIo3G/aHo+ldm44woHY6zdPB?=
 =?us-ascii?Q?8MxdgVmG5gBPncCPAqRgfjJcwxR8/mNXJWlwWGVZsYXV7hG/bOPw9+fM/eQx?=
 =?us-ascii?Q?scRm4C0oCDR2UECYnGrePdgL/GNNa0B6nXeAb0sbIWwhpxF930C1vkgqUXQq?=
 =?us-ascii?Q?geBioYZiPuR4rT4wMSZglVvHt3XdIYSsNYiC4xiTmolMMp7cxZ5eM98ZrNBY?=
 =?us-ascii?Q?6HH/fl0Ykz6BoppsdKXnfgNrIt89/KgsPL0qgKYxGcBYTUdgg4NwMo1RqQbL?=
 =?us-ascii?Q?08tgJyfxG6HTrF+jPlOPa0WmZw3dFzoaVHqGC3y/EEY20WvjMr8kb1/9dbkQ?=
 =?us-ascii?Q?wmAfDjGHvHGtJPkmD5cjQI1U8sLO172P9Bu7WsvGEUArYb6GAtoiiyKo87H9?=
 =?us-ascii?Q?ISL/9wtjL9kuiVLZDgSR6BdJ1S8UmHrP6XSToX61OKdbbzDx9EN+GU85gEii?=
 =?us-ascii?Q?AEqTjYDHkRQ5fMYuw8bx+SlADyGTLuJtiWif7f7guSwLUrb6ZIfk0e2M5B8B?=
 =?us-ascii?Q?iB/yzNWbB7A/v65tIBbDjO63SOPZuHCmneYDHBi4IRc7qIAevHkGLng5uhcw?=
 =?us-ascii?Q?G6MZZDxI3Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3199bd4-7399-4fa7-5e20-08df5cab3d60
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 02:04:25.1615
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jplJn+9lqbqgzWHCJm+5Wjzv5wuJecH9ABX/hBRZn5WsYRO1SorgiUuUBqbNCsvYljWVHsrD45hp6EjfpUrGIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR12MB9825

The platform driver references hda_acpi_pm unconditionally, so with
CONFIG_PM disabled the dev_pm_ops structure and the two runtime PM
callbacks it points to stay in the object although nothing can call
them. SYSTEM_SLEEP_PM_OPS() already drops the system sleep callbacks
through pm_sleep_ptr(), but RUNTIME_PM_OPS() stores its callbacks as
they are and relies on the driver to wrap the pointer to the structure.

Wrap hda_acpi_pm in pm_ptr(), as the other HDA controller drivers do
(intel.c, tegra.c and cix-ipbloq.c). On an x86_64 build with CONFIG_PM
disabled, the structure and both runtime callbacks are then discarded
and the text of acpi.o shrinks from 2505 to 2105 bytes.

No functional change with CONFIG_PM enabled. Follow-up to
commit a41da0bb086e ("ALSA: hda/acpi: add runtime PM suspend/resume to
the ACPI controller").

Signed-off-by: David Cemin <dcemin@nvidia.com>
---
 sound/hda/controllers/acpi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/controllers/acpi.c b/sound/hda/controllers/acpi.c
index 91dd9a9a08bd..05ee2aca8f8f 100644
--- a/sound/hda/controllers/acpi.c
+++ b/sound/hda/controllers/acpi.c
@@ -352,7 +352,7 @@ MODULE_DEVICE_TABLE(acpi, hda_acpi_match);
 static struct platform_driver hda_acpi_platform_driver = {
 	.driver = {
 		.name = KBUILD_MODNAME,
-		.pm = &hda_acpi_pm,
+		.pm = pm_ptr(&hda_acpi_pm),
 		.acpi_match_table = hda_acpi_match,
 	},
 	.probe = hda_acpi_probe,

base-commit: e98de5351ed1f153c653cd434b09554201607764
-- 
2.56.1

