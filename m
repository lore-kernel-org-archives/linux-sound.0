Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997395;
	b=gqgalGFM9PSazaSAF4sznIFjfcEuJoeDWZgEO2HXr/22urfbGT4FtvACC/IXmgPWrXxk
	 awY3JbYrwIHppUWm/axZYOAJZPGRsttH2lx9ADLaiKyszOsWUKQNST6E7dmjAFS+T1b+a
	 0sZEuN4HPW791WCZ7GAUh4T73wvXIhjI+L8ez3tM2nHFaOTzE3v2/6NXIh4I+kKNohtVP
	 /mUoSYQpmZxptOytgMorqH8bPBjxeeh1SiW5/biS/jOI+CV63dQv61LGbD+GvJSzK+oRd
	 NM7LkwvUqzI6VqIkgzqv71pompp3LzITF+u8ap+WPEAXuZxcK26CFMifYeRsIS3Vgag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9VajHmpEJDwGvqLblsipWAv45upzvDK8U+nZodlT9oQ=;
	b=Vgi0evYyXIfeNOZySiiQCT77MYUdx9DyPLzHhEWz0B9Lx2ThN6x52WRH5IsktkcRVHon
	 WGamD7VPI3Ri/op4ISJWWIbPRvh6vbJ47xGLfDgzqLmSXHJthIZm3klCFGmEcnzMP2gnu
	 ZpwfrloYTL6M03VMn3GdDwz+Xlcf8HXPogksoV4JZUrvBg2l4JbOWT5pTZh4PMdaGpRjn
	 Ur2REoC4qAlrWGRg0wC5doT3FjpIKbp80vj6Fglj6llanPQs0T9+gSBA/cInCnAFbEN9M
	 FTcnHXvRtIwtpmmZ0b3W7GtfDAQmRls6KQ2DgnIWcJhL3SpWBB3Log9/KDFnsftwyhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=dX8tufWQ;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=huj7ksCG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80073606A31C;
	Mon, 30 Nov 2026 00:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80073606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=dX8tufWQ;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=huj7ksCG
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKKsJh140770;
	Sun, 29 Nov 2026 18:09:31 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=9VajHmpEJDwGv
	qLblsipWAv45upzvDK8U+nZodlT9oQ=; b=dX8tufWQ6eiezBR2Jt0Krjp7TGzEA
	GndWAHDqv6LB3rCQGHQCAH2FY8EPebJieYSUFjhiKvudpYxRux5a743RV9hYDrQy
	HGV3b7TpM6DJTUDQRMUXuES3yj4qEdOXJ4bg/zzQu0cS9k7JE3czAs0uCl64D4ot
	fxOdWwUMnK1E9kcUJoJUbL8t/zlg9GY9uuj8b6BSna4MIK5cWan8SerZvk1hJjFY
	rrrExDfC+whkx+o9Pv/Zy8kcoCfS/n7ikMHOzvtRDvDGRAKJ4s3t5oTUThlHzmN2
	1tUJBNaot0a282r/tCeDtlOnRhv+EyxdtBmpIJUUInm6zy7wHG9aY5WUQ==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012040.outbound.protection.outlook.com [52.101.43.40])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8f78agku-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 18:09:31 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AE1iOw/mXN3BeUO7Cl7Iqm4MlWHnzwP3P//RPKhJST+8bRa5BJqfLp/57AQElGZwtFo1dyzQPXsX+QL5cj91pHi4LxTnJYjYIDIh2bVPq2DdDHujpBS4H74z+1npHub/QXXIyJSnLSQcfYRdYWA1oFfsVWjOeaAQH+kP9DXLMVD3OKOUmkqwXRo8ZRBZQ6CZf112qv4dU8/i9li7eQSxisuCWJANM+OTHOncSXfa983ggMI9bh5DiFd43apiuo/xfNTbCqwKeKFbCBJFb2mOYqxauyfc8MtpUbvPGY0aIaCjvNTm1gOeDG/N9x0xGn8TqSpnKZBCg1y27TSc+UHT5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9VajHmpEJDwGvqLblsipWAv45upzvDK8U+nZodlT9oQ=;
 b=FePn5NkFKDiAyKkkJ/ZUuqwDGiwO4R3sTadSTYkeY5yeUjdxtit7jZbOA3fvJD3iGNoq3Qpjzc3XnXfR6Cvg6BQI81iQWk+EQM/xmZ0ryKPhALYghMKFAnmbWHuGysM5GSW7Vr7vNOPS07AxGPhDsw4NtGxPWHSewXEfNgYfUUn+FFgUDKYwaWjHB4A/8BwE/cAEvgqd8HMhE5w7rKnRv5ZZPgs8sAaFkRvSrSfYWIA7XNXiNuzP2fxtFJXJBIqZiR9zJsf4DMVraa5P3B5oKIYJAWH2LwsT6Gxb8mYH/IJ7i0+/wFSEu5mwRDawO0Lvw9KhoRNeIRv2ajA5j+ElZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=amd.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9VajHmpEJDwGvqLblsipWAv45upzvDK8U+nZodlT9oQ=;
 b=huj7ksCG8NjCW3sNbTeyZ4fomL6QKoEInAaRfAORwnCzkSHX8XL5t4D1k4FagXcwbGYpZ/SaWzc0YhZZRnXWsy8aYKgaZU3mkhn9+/tflLFVduP1WUnbHkpC4XMwjYgXSweJQ38ilr5FMzI3JQ+K1U4aAzpQ/upkysYWqEAVAIA=
Received: from MW4PR03CA0040.namprd03.prod.outlook.com (2603:10b6:303:8e::15)
 by MN2PR10MB4192.namprd10.prod.outlook.com (2603:10b6:208:1d9::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 00:09:27 +0000
Received: from PH5PEPF00000030.namprd04.prod.outlook.com
 (2603:10b6:303:8e:cafe::79) by MW4PR03CA0040.outlook.office365.com
 (2603:10b6:303:8e::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 00:09:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH5PEPF00000030.mail.protection.outlook.com (10.167.243.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 00:09:26 +0000
Received: from DLEE208.ent.ti.com (157.170.170.97) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 18:09:26 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 18:09:26 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sun, 29 Nov 2026 18:09:26 -0600
Received: from LAPTOP-70RJ5B8Q ([10.250.165.249])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU09Jkq3163384;
	Sun, 29 Nov 2026 18:09:20 -0600
From: Baojun Xu <baojun.xu@ti.com>
To: <broonie@kernel.org>
CC: <tiwai@suse.de>, <andriy.shevchenko@linux.intel.com>,
        <13916275206@139.com>, <alsa-devel@alsa-project.org>,
        <shenghao-ding@ti.com>, <baojun.xu@ti.com>,
        <linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <k-yi@ti.com>, <henry.lo@ti.com>, <robinchen@ti.com>,
        <niranjan.hy@ti.com>, <pin-hao.huang@hp.com>,
        <Syed.SabaKareem@amd.com>
Subject: [PATCH v1] ASoC: tas2783-sdw: ensure PM runtime active to fix no sound issue
Date: Mon, 30 Nov 2026 08:09:12 +0800
Message-ID: <20261130000912.492-1-baojun.xu@ti.com>
X-Mailer: git-send-email 2.55.0.windows.3
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF00000030:EE_|MN2PR10MB4192:EE_
X-MS-Office365-Filtering-Correlation-Id: 77223354-08fa-4c60-40b1-08df4e76325f
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009221727099003|261009223327099003|261009223027099003|261009220027099003|261009221227099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
 tiKpOoDyr92jvAWsl8KZgsHIrkrB6XtgH11GFViWdZElH1WGzRpVzhRBcPRILPQGlTO+zuskwSSc2WsxHrqK4sF8ZoVJu7gsGxXbJMrNJ0n1P7KG6jmp4I4nSLdhd1PHQTdTxTFnuYZHApDmFCDvybqXm+oUrAAmpszLnZgmcvPgzamMFl7TQp1WEsCtX+4Uk5eIH2sSRgq0Y5gShmbFAmPQZE5G7YAok4fyoqVao5pUj2w1TUMQwVW3ZEhhzU3Q7YgtnHvZWNNNFxKdorM+LOx+N04A1BxGLB6gZFBUZ9WCm8VPn9HkWn8S2GNgE5AWAWIZA2HzO9t1G7DeW1waun92M8RO7viuvPozAzF0dUpkvZgGyEUbNWrrNqVtg7DNl57s7XTOox4+hZ1mni1OEfccdsVvnUX19xCr8W4GMFW8c0DwykN64mSCAMxMf8dLEHvuHq9UKVepn8Iy5UBq3SDv9k66TnLz3ylgJGfE6MghkeVkMHJvOn/VPrbd/oJeyjJh+oWDsf5hANIBL+BiScTvr/yXRx/HPNqq5vbM9eYP7s97MLvoGR62X6c47Ute6OU02Fu++TPB0lkIRI6sgsDF2PFVWit+nCwOkQMVFY/XTw7HWrOXCKhUH1CcFvr8ngA97kRhYOVZR8gSIXDnyPgGSr5GL8UdMJCu4k/tg5hYhNfXnWPhtU8tfW5KMSNaKtlGXudh5xhY835JHq9avg==
X-Forefront-Antispam-Report:
 CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009221727099003)(261009223327099003)(261009223027099003)(261009220027099003)(261009221227099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 C/8KxSA/miepiaD0Ni9MaPib9Ohw5CNDelFAWpNvDQ3gz+y0dG82PRP9AreYVoBYEXmD9HeGxkeMcQPiigPzgjsOSngvvfOC4Ljij/ObEc1Kai5skhr7xHaeVZ6pnoy+V+sVoW3rNguDcmg8qcih16in9yz0hA7CyqjFsrBBv7rYgBXO0xBav7hygo7eE4PXhRkZbp/fTwo4t8ku0a5epIUxYgdsR10wFU/ttbYx3tglPpXVndYxUd8hgOFvkhvMk1KrIcp1z/ArwfATH0kvqY6NJqh3wm12qP3WD+SAzfFaXdDhAMRa/9kifIi2dDQSwRnBsW8k3aBcfwDRiZwYK6KC/ndOkCi00lwZ30qZSZF79jxdJ4pduosD1aPfPyHD+qpNt0XnD25EvGHQbHccUxALNmccWXctaWzGZj9coOgj9FNh20fIJ4PqqkcuNIt4
X-Exchange-RoutingPolicyChecked:
	TwaU+wm7Vu9RNg2lzwnvhdQ7pa4MulB9kX7OgLib9EQZ3proBb6AlwwHJfSZQsi7ykHT9qQa9DCIC6+/VdNEI+RC+2qmeC/tCUr6rdh/nCaIk/CvMEoMcdKdl6SdKL5wUoOSDYB6g7yBRqXhZzU7SE3LGiDgDGwuL5VGEc/uCimYi3V9nlCd2vnggvMI2UGVVFYhiWNk7kgbsQwIEJ5T52w4sveO53GZk+xcP65cyg3YaFelF2GjYVJVdwQkPDEV9iJKHBe9QYuXlEBrALqgsOIaGg7kr7dvgFAS7j7EI+kZSz7PQMgL2+PYCndwM+kVZx2MxjilGsxS//dfSqESQw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 00:09:26.7138
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 77223354-08fa-4c60-40b1-08df4e76325f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF00000030.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4192
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAwMCBTYWx0ZWRfXxV9nOVvxdBnU
 d9Ckk3QvrTiZe16srKMm4jB+ujmpV50uzgz6+vNqQDGwmvONYngPpcS7xQ7OjK950BK4nyCxOxc
 zUunVLEyrjsbjVs9HRMyQRl9NOajXUk=
X-Proofpoint-GUID: J3lkHo5TX9AsHIIECLIWxL_UjFkhGyWc
X-Proofpoint-ORIG-GUID: J3lkHo5TX9AsHIIECLIWxL_UjFkhGyWc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAwMCBTYWx0ZWRfX3RaDs+4Qih/T
 lkV+z3F1lwjRxe4W4fvykXW0lU8mRKt6e4Po7UkJnjVOV6TZO41YdtnAqsfhpww1LzXqQwlqKQS
 4krz+rQHhapubuuqumPv25Jjyl6WVE6GA8MrQzZ+DoU+DT1+AjfCWhuVeXg5x+cd0VlMdZ+B7as
 xCSkpc+8d57F3waFyEjx4EUlhNCvXiFJJV4nfCVF95tiXvVnicK3lZRW3qQ0kes/xEsHDk0y5kV
 zP7W3qfvtLchh2gLGtWiVnbCi01L3WQPqfd+HaEjxPxB2gKOx58Mu6LrJHzHAe1Z8nBMH4+XuIm
 XcaSM6EyEvO37VSvIYukc25f7kVNVunQ2ub8Xq8Mnvrnhn7MAZD1HlKt8r/xe5/vBysQ0N+Fqk7
 6ZQnSxsz4zGwmQJmcKWxUMZQm0FTXYwaAZlvcnCUQO+e9fJ0C+umu4/7Gz0AfYnn64GMogTGecH
 b5QqnpOW+To8zOV3Y6A==
X-Authority-Analysis: v=2.4 cv=DbGCOftW c=1 sm=1 tr=0 ts=6b0cbebb cx=c_pps
 a=cXHsTeABgwIgPhuKzetQTw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=SZOVlGxPz-seD4q16roA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 suspectscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300000

Fix an issue where sound output fails after multiple reboots.
The driver now explicitly ensures the device is in PM runtime active state
during initialization/resume to prevent the codec from remaining in a
low-power state..

Signed-off-by: Baojun Xu <baojun.xu@ti.com>
---
 sound/soc/codecs/tas2783-sdw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
index 08b37e7b3a9e..86c1fb153abd 100644
--- a/sound/soc/codecs/tas2783-sdw.c
+++ b/sound/soc/codecs/tas2783-sdw.c
@@ -1105,7 +1105,7 @@ static s32 tas_init(struct tas2783_prv *tas_dev)
 	pm_runtime_set_autosuspend_delay(tas_dev->dev, 3000);
 	pm_runtime_use_autosuspend(tas_dev->dev);
 	/* make sure the device does not suspend immediately */
-	pm_runtime_mark_last_busy(tas_dev->dev);
+	pm_runtime_set_active(tas_dev->dev);
 	pm_runtime_enable(tas_dev->dev);
 
 	return ret;
-- 
2.25.1

