Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506291;
	b=WolOrHJO8Cq8iaEMoe8eCsEyUEHdo1hqK1tKd5IS94VulDb6OQdd1w4y/4r/XFBX61oU
	 f+nAuNGkxwANOyZGFs2upMtBok2L35cJcCjqSDwtCjps6p5izX4HgvSSMFBbsaZZnWdyI
	 eIRJRXnxOdCwBSxASJNoziIp3Q7gRLqqwsSmlzVUoqxlzKNy1NLfrsIXKmG96E+z5t7xI
	 QdaIALyaLqxMZsHAcWNLZwdq8Ks8n2A+uvAUo/V/MJEhwZSyfVvjZ5EUrZSXrS8GHPlZO
	 8giehi2KNIiMjiQnE3EKBmAk/sL+0he8yD0XQLkL1KsYqKXw/NXR+JlSSwRahtz0KBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506291;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=NCS/JVan/hgsbwPgRBq0jsQyWtyHoy4FyxzOxjPw75E=;
	b=n5MEqVWzpFEIwhiNnFS8+sZw8cBQxCtrX28z3c3BcV7obxfNQFrUoA0tuNgss7VcT0B2
	 KCKojEwUcHeb/0jeNLyTTeJ1AFQu0MbCPYxTWwJBWf3plxnMGWwZxp0N3y7gRZ2Pn8hCH
	 +5G8OwJ/xkeRqrP0FRfYcHm9jurCd6U62IMQaMN8PJRJaa5UTAdNxaDR3MgvLccxJykPo
	 btL1qdIgC8lulCp9eDZiTMeMNahA4VyrSgpL84s3EbOYOYNNHcYTRa7IgfS0A/MY9/Ft/
	 QJbJFgE2s5kMu8UWju2T11/RZ6e9PdjP/1NliTKi1QOC0ziHEcvhNo9LLf95NiXNnIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=35D68Rel;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.68
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011068.outbound.protection.outlook.com [40.93.194.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53063606A338;
	Thu, 17 Dec 2026 11:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53063606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=35D68Rel
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZArSuXHXB4Uxuv3adceLQnYfZL4Xn7ujb37qhtR+sEAhG64CzUg7wb0+yp25FwvljpnZnXY24ruzVtrqlXPX9sWhhxW0wJ7Fab7DYR4bZW8H15AFL3wOTbx9pf82eZDRnhhaXM3Q7zPl5+wrr9Mukz/FopL20jlWPDeRgTMwsTbfPHf8FHemYMAa/uHLwGlvdLq81P/iQmxm+FQL3De1O0pZUPv3nsZ/O1ERIvU07QbWB/olmMKJTpamxTL8gOhKy/wdssHgML6x+ZlMfePmncLKDvrN4fUpP84BDXrYYVjFuBorhlrVFCjdnw72UBFokOYwbZvQPdtK75aTFfU+jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NCS/JVan/hgsbwPgRBq0jsQyWtyHoy4FyxzOxjPw75E=;
 b=YM3vUZ25cKsuDPtHNnD/Et/W3/tKpkXs5rbstIaWNCZp639kQM4NLAiDMX/XBHEqITabJP1ZyR9mG4ygiUHQZ1LAMVRBv57s6d3sQ3gkmjhQM3gU5M9nsDs5uKQgQzoswK8M6JPjA/QwywmGGotqzh+irMx44kifvb7GSqz2mFA60qSbVAxbgk1rpRvRzfdI5Ua/5Dgjd4qivV5xGnGJqRqi5g8NhU0TfqiBNUcehyJtycWxf6gWN3h0pSDTiIGqNcX6qW8Ab7HLz2NTjLpourgYW0gTBfyGHO/wMHAQo4F9M3qZGW0UfjqMnI+Jb89lhOOZ2gXl6kKnjiJRQYFl8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NCS/JVan/hgsbwPgRBq0jsQyWtyHoy4FyxzOxjPw75E=;
 b=35D68RelJIPHMod4DZyXfZeVogo7n06pkE9WgmIDOlxxvD7PnWdBJKAF1EJzIm6xugOqqXf1mL7M6x6xSHs121X2bKz0C2L3iSDFb0uv57YRc60fphEqKypOdT3qn4dzu4XlP7RuWbrp3T+00Nxm1c0McjfCoqXBrOMfItdAyjA=
Received: from DS1PR07CA0004.namprd07.prod.outlook.com (2603:10b6:8:456::14)
 by MN0PR12MB5954.namprd12.prod.outlook.com (2603:10b6:208:37d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:18:07 +0000
Received: from CY8PEPF00000056.namprd05.prod.outlook.com
 (2603:10b6:8:456:cafe::89) by DS1PR07CA0004.outlook.office365.com
 (2603:10b6:8:456::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:18:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY8PEPF00000056.mail.protection.outlook.com (10.167.247.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:18:06 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:18:03 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:17:59 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix hwidth for skipped block offset
Date: Thu, 17 Dec 2026 16:45:00 +0530
Message-ID: <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF00000056:EE_|MN0PR12MB5954:EE_
X-MS-Office365-Filtering-Correlation-Id: ade03c3d-85e9-4673-f90a-08df5c2f6cd7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|261022075727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	DFLxog/ejoAGqkJNeXZ2kh3xb96E/LhFlQYLGN9lTOtiB3kPvbmkNVfP467aISpFrvyD4QPCitA/hUSMrbnE89GeQ3MZvBJN2dezw0HXcFST85H2KLdL9r/mdix/Zj6PIin8eTx1sjbgkopDASBNHo4YFSIg3J5ly+KObeUV3XJgpU9ZyfGc9q1jNLPP++0y2VHgAv/onSl9sUpmt9EO42wuuIlRDS6alifECpEM3ZtOmrZ0C6qvYRqcwLHGq7qN1k15jV+LBTJZnXgGofJoY8LboQsg6oStKdFuaeKN36i/XbiIIYBBziIab2z6zx1eJew5C4LZx+BmnZrJZeEK6XDiFcwtiN/c6r04ghVd4LRlTO5C+HeFD6nCBraNxAVtjtqoANfSapsYlCBNEer6r8k6ZXf/z3uEcWRdcOzpgx85SFp6zbnj0KH2K/1UP9BTr/4B7oT6B82EeWT2TKwUdCSBbZYdgQPMAaMzinwAn+/ARa2sX9GkI+O6eUeYVCpzQTOvHEeIbCZQrSU7iQtbmTXHDguLRWnsUg/r/a+ojTXxhsDcaCqn/3FkK5Tes91crlpCUPrUE0pQarmXsu7EtCOHtpOGgE76nykGH0hlp3fR4Fk0tRrVUcmbs4VN91/42zRNFXFuQnmceBD9u8TE9kU/IufHQZPW273FB5kPZjBS3gBXFwMzqXo+T+HwkwvaTzhwUIh/qBm1C6qlxz8nJg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(261022075727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	J3suubIkOkf2rgGkndbQa3uJEpnUZtcWb29kXMDzk/StgJzPh2j4uyjjSj1Z82qgpR0sKI8+2Gr0UDmi+yHZjWtxcrfjNDgOcsRDE1sgOZTPCnMf4xDalr6cCP5BZOsin7Mb89wGRm5siVenHwXGyw2eu+QKnsD+5qUZhI3VPdxDz+/b+jasBtzx3R+EDfWipsQirNb+dHu9q03Tov841cUybvY8bN5VhNrzgfo3GS7NUHEPcMW4apwSsTouPRMaIoybewrtiEqv7Vr29MLnyZ/HBKc0O9h1+vp45aEIGxrDErG/XV32gSUYiweyN/5BAbge+G4fkX2VmvZ0mCWSGDW3b+aZ528GW/3Hmx4JRkhJvX09vGa3vIV2oxUVturmXEfcnQd1VzO1IR3myPQ3uUgz77wG3gkgpFuZ+H6vDL+r/gDlr9AUB2yx0bRNCYm9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:18:06.8335
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ade03c3d-85e9-4673-f90a-08df5c2f6cd7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000056.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5954

The hwidth computation in sdw_compute_group_params() used bare
payload_bw when calculating the horizontal columns required for a
stream group. The generic transport programming starts payload block
offsets from block_offset 1, so offset 0 is skipped. Without
accounting for that skipped offset, some frame configurations can
program an hstart/hstop payload window that is too narrow.

Introduce sdw_compute_hwidth() which adds 1 to payload_bw before
the ceiling division to account for the skipped slot. Also skip
groups with zero payload_bw before calling sdw_compute_hwidth(),
and skip groups with a resulting hwidth of 0 to avoid emitting
an invalid hstart/hstop range.

Fixes: 9026118f20e2 ("soundwire: Add generic bandwidth allocation algorithm")
Signed-off-by: Poojitha N <Poojitha.N@amd.com>
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 .../soundwire/generic_bandwidth_allocation.c    | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/generic_bandwidth_allocation.c b/drivers/soundwire/generic_bandwidth_allocation.c
index 214a1be6c33e..b400f4c6cd5c 100644
--- a/drivers/soundwire/generic_bandwidth_allocation.c
+++ b/drivers/soundwire/generic_bandwidth_allocation.c
@@ -15,6 +15,12 @@
 
 #define SDW_STRM_RATE_GROUPING		1
 
+static int sdw_compute_hwidth(int col, int payload_bw, int full_bw)
+{
+	/* Account for the initial skipped payload bit at block offset 0. */
+	return (col * (payload_bw + 1) + full_bw - 1) / full_bw;
+}
+
 struct sdw_group_params {
 	unsigned int rate;
 	unsigned int lane;
@@ -204,6 +210,9 @@ static void _sdw_compute_port_params(struct sdw_bus *bus,
 		for (i = 0; i < count; i++) {
 			if (params[i].lane != l)
 				continue;
+			/* Skip inactive groups to avoid an invalid hstart/hstop range. */
+			if (!params[i].hwidth)
+				continue;
 			port_bo = 1;
 
 			list_for_each_entry(m_rt, &bus->m_rt_list, bus_node) {
@@ -278,9 +287,13 @@ static int sdw_compute_group_params(struct sdw_bus *bus,
 		for (i = 0; i < group->count; i++) {
 			if (params[i].lane != l)
 				continue;
+			/* Inactive groups must not enter the hwidth calculation. */
+			if (!params[i].payload_bw)
+				continue;
 
-			params[i].hwidth = (sel_col * params[i].payload_bw +
-					    params[i].full_bw - 1) / params[i].full_bw;
+			params[i].hwidth =
+				sdw_compute_hwidth(sel_col, params[i].payload_bw,
+						   params[i].full_bw);
 
 			column_needed += params[i].hwidth;
 			/* There is no control column for lane 1 and above */
-- 
2.53.0

