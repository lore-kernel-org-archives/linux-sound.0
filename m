Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506032;
	b=LYHBpycBcO7XITsCuFoT4dusURAoVurdHQLm95/0JQeumNH+SFTIP9wW69kZQCV3aBdZ
	 WsxzFNSACVaN6n+8VXi78dp7wIlC+Bw+zWk17e9t2NYvQvMfhx0XBQh0PCz5Wj4v+qbU9
	 8ifvK2mvB8Nard0UE4QvnxtK3xENYXxnLWgVwwgtjt8JN6IKPgLTI3Q8q7Jhf2p9QNAVe
	 /yVztom4WXH6zNU0ePRwDT8797EvizZd4MEnYiBIaB4nxWUf3KV/xbRGzI/LaRQldVUp+
	 a1r7y4/D5PUF80oQbGhvbg1PzQMlUW1MqWTg4DPRMPMkmmtJdSbvEc+XTVQAZ9883Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506032;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=avrUWY+w5rxAwyniuRcWPBHyYnBp53WUj4aCtyBS7TQ=;
	b=DMaVWSD+2Kk1DBP2yUjtlgTkwHg0fBy4TWOb+FbeqwoHQ17h0Zjh9hXISLlIZGkyi+rj
	 7LYM6Vx3YteVrQtZKPO1/N3Piqw8pTburOXRKcPPFVLFhCCS7kvv9czpc2ZPZJ8hv8ChB
	 MIOW8PJCmQWjRr6g3YPYdZMTCz1gB2vh+BxI2Qc8TQeAy6kAPFp/G4x5HqGTHlmyPoHax
	 p2HPa1l9HV3BE9qE/lxfvDtz2Glabj3IPNcn6vSPAF7Sq4FIRo2/qS0zB61U+xmVHnEbh
	 YUE99BIfEiy/vwSTTPLJQ3ao5U9bv7JMVuXb94SQPX4hGBozpZoAaeD9NiXHqZKo1mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iaI2dJyl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.23
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013023.outbound.protection.outlook.com [40.93.201.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6799C606A6A9;
	Thu, 17 Dec 2026 11:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6799C606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iaI2dJyl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MglPACyeSnIR8YR76fRh9Xe+zNIjecddbdz/WYKNNbM2ok5YknipLUr2ovCRD9cK4u1ss1zmH9UkpXSgw3aJ85S2FoDc/BOBi0H3AtEXoSEwoWdh8EAJGKY+jCzcDuYa2kSCxJLZ+HlSp3jV0277ktDv3eQFuwBkOp9rTakrD3VlagX4SHUHLKY8gf1nvtfvz45Y0i/qGhDeoNqnefFRbC1QIx2faL2kQzsnUfewEz3oqQk50RuYxZDQZ8bXQat/b7HHaDv8Bt+gvkSW/93IoCttdZzKoNRAr4gW7SCmhe0mcO0aBCIzc807+Zp+tn4aCbUz25B9DeT8lJpdEMTCXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=avrUWY+w5rxAwyniuRcWPBHyYnBp53WUj4aCtyBS7TQ=;
 b=XyH1tjAWvsXM7tz/0CvDQFqVAj5zVXtUGCicE6zucvbmzDozylfMdyF2J9rNMZ82Ez2isKcFOgpzBZr51zL2q+/42pYwWIyxrOWoZNBAFX9RLPXAZW1/najQt7yIl/1EWjXHKPlfQpKKmpe5yqUCQQHr7gNMm84H7RgyfSq/qfd7IgMq4IEHi+Ii7frywI/uiHtrDD0mBAdpVIePzzBppAt2HO7ht+4czoCHI6yFxkTAB3664SpmqUmmcgqrjP/gaoaWN37Ks9gXH/wYGlzWs9aRte1AOY7oVBTfUMRiZo+t+r1KfouJqnkBIK0IHMuU9bBYNXfwou2ltFm6wE0N6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=avrUWY+w5rxAwyniuRcWPBHyYnBp53WUj4aCtyBS7TQ=;
 b=iaI2dJylcq70O0kLBTOkGE6uIFSSfoknzPuJIb4wpBVnf6oYIQqg8MHSmRNCyZPenhzoB2mnQDDtjjO+38Sx7M2BOLnC4ungijzurDDbV+bf2cTtDecnFanImxBK3qzJUWknPYOp8o2Cwo8voUnU8R/Nc+FT4/797SwbgcUEETQ=
Received: from BN9PR03CA0271.namprd03.prod.outlook.com (2603:10b6:408:f5::6)
 by CY5PR12MB6646.namprd12.prod.outlook.com (2603:10b6:930:41::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 11:13:46 +0000
Received: from BN3PEPF00022BD4.namprd03.prod.outlook.com
 (2603:10b6:408:f5:cafe::76) by BN9PR03CA0271.outlook.office365.com
 (2603:10b6:408:f5::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:13:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BD4.mail.protection.outlook.com (10.167.248.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:13:46 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:13:46 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:13:45 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:13:42 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v5 10/11] soundwire: amd: guard DAI PCM caps by acp_rev in register_dais()
Date: Thu, 17 Dec 2026 16:40:21 +0530
Message-ID: <20261217111137.3576904-11-Vijendar.Mukunda@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217111137.3576904-1-Vijendar.Mukunda@amd.com>
References: <20261217111137.3576904-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD4:EE_|CY5PR12MB6646:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c2599f3-e603-4f0f-4bbf-08df5c2ed1bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|6133799003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IjYutkGMrl8McV5YxvyGWE3LPBl6B7VxLhLzydrxNwCg8g32wDFE6Hws0iOAtwHlOcGd9Mf2OpuXyHV3OILvI62TXBi3Aj7otZONv/DubLokLDo3wvXMpXSj+N3STYJWkiCoUXHYXcfx2AIwYxUpYY/OS1wgwqV/FmtJUM//zG+ZQ+iLz/d0ABxhkvz+qewiQcXczbU+X6LSAuzTPVoVPt+8w/sCreD2cgaz0bMKrff/30VjeqCrsaTKyJpjg/49v5uQEI3GSaBngjtqdCqNxGtJhuM2GPtLtmYiVP2qdx2byrpCcymQf7Ck1yl9CKD/dUB7Gj3gWXAlVky8ANqH4DoICRdR3Q0AgFnJNpa1+cWXMWPc5Xed4/njGqj48BRbFZzUbXz63TB4z5AiYDUovlM+52CuxijAHeKpunZsdPoH36gaRU9fxVlNjLrqFT4MOGmR5VtljmGkK72Qw860c4Kn+/nWS6WHDPxzGu7q5cD0p+E08CBUcA7Xyf6vQqYF4i6GkANb53DkawLIRhpXSDvZzGF5AY/OY3rqZic3cHrddsmrxfhNPJCExajAe+/jDQT0tRz7AanCX1+7eqksKkMZ2m2xXxWaDSpVOSZnkhdRUzCrB3wILXK6XpqrEI3P96XAyNb13P+erzW3R337WGQSonQ7Lu6ZQ7JGxbS8BbMMCSkEMW/6LgPFdrWRRdLchmEUnBUaEdJbKMDMRarn4g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(6133799003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QjnetOp4qopX3a9xnbTQ4AiNDscNGyN7xAHKybdNeoIVZzT0O8pxBpFltOfMmYdA4yCgGchoBf4Omqem9fhTpq1E9NOgudZuq+52Q3M+cZrbGLzoUOI9wFyVNuLs6h/A9PutUULYBV8srRa1lhKG5+xi8oZ1vzygpOM/sIkjt1fZBrxUXi5ZF7lMaoZckvlcUtNRkhxtthhs9kS5CeUK01S5qIgO4BHmsS3V6XFEPJGwSTlUuiABFPQmfxu2u9tSSwurAhiKVEJxl0YF2Tt+EGjEb6vgOa3CDo4q6IGTwn358wySusCrzeuMTUQtP3bEWocfUf0Mrw+5ok/3YW5sb7apiM/nvj3S5ey4ZpMiV7Oq2KkSPW9/o0chkGk0of9XfcnGKQ4OhaT4HpqhYLBCMDB5ok/uer98LwTV0LMidci+vMlArrH2QlVMM5kU0xBf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:13:46.6682
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c2599f3-e603-4f0f-4bbf-08df5c2ed1bf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD4.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6646

Replace the bare stream->rates and stream->formats assignments in
amd_sdw_register_dais() with an explicit switch/case on acp_rev
covering ACP63, ACP70, ACP71, and ACP72. An unrecognised revision
now returns -EINVAL at DAI registration time rather than silently
inheriting capabilities that may not apply to future hardware.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager_common.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/amd_manager_common.c b/drivers/soundwire/amd_manager_common.c
index 149122cc3f90..987283d06cb9 100644
--- a/drivers/soundwire/amd_manager_common.c
+++ b/drivers/soundwire/amd_manager_common.c
@@ -403,8 +403,18 @@ static int amd_sdw_register_dais(struct amd_sdw_manager *amd_manager)
 
 		stream->channels_min = 2;
 		stream->channels_max = 2;
-		stream->rates = SNDRV_PCM_RATE_48000;
-		stream->formats = SNDRV_PCM_FMTBIT_S16_LE;
+		switch (amd_manager->acp_rev) {
+		case ACP63_PCI_REV_ID:
+		case ACP70_PCI_REV_ID:
+		case ACP71_PCI_REV_ID:
+		case ACP72_PCI_REV_ID:
+			stream->rates = SNDRV_PCM_RATE_48000;
+			stream->formats = SNDRV_PCM_FMTBIT_S16_LE;
+			break;
+		default:
+			dev_err(dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
+			return -EINVAL;
+		}
 
 		dais[i].ops = &amd_sdw_dai_ops;
 		dais[i].id = i;
-- 
2.53.0

