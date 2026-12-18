Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797636186;
	b=BnwPQMvk9TNJgwInUfHvm+fFyhgVj+Gb1cuhVLWjtVanyW5IYy0PJhOGkDWiqHJVn8nt
	 SHJPfF7Qur4cHrLdyeiAuvkhes/NG/wIL6EhP+BOXgJ4Y4n70yQ1wreAQpKmjoaTCcC4Y
	 2AE8jC5mJ3AWkDuEVJcaFRdi78y8KDtAgoN7/p3rz52iyVA8mXNSX6FdRiewS6cZPa11f
	 5trM/fpML4ayZCUl6Gz+0qjN9u4d3cOYU7GlDTa9pHq79mW/acrFKUTIU366iZ/fr0Adp
	 QKrf8BdDpaE9Qt/p32IZLVAi9FWDVv2QSd19DFVV+M7P2D+Jp50/uQvyu5IIj1JAMFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636186;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D/7Gpe9J8HWrg82N0FCXXFv56LwZajLpezFj+xq4feU=;
	b=SaHevfgd/v+N96OLDLoFiUEFFaOBjOVDZgjm972uy6nHY8W4Ua3QB0Wx0JGXicKRg7QY
	 DrptEg0ZQLCuQl4y8lxC9n4gPk3jHGUemeZ4QCz5f+BWX1xp5kwbIo8W7aS/nu+cPjoVS
	 fyx5hJd2N69vvxhK2WuzIvgLnoleyI8rDU23/RC+f1y28S67S+Gl/2JXruJM8L8HoyZ0A
	 5CzSRQqZSCyS+tpUrBhZToIyYRNLFvoQ7gYaVKhmNdiD2RvYa8dtS8Y4pBTyw5TK4HNCj
	 3/IKkeOZaTCj7asTZ9lJX9RaYbIdA9ykG/kwUEasiOYqL9eLznFBmdup+X8+8yyrBHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RyEVjULC;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=GMxWloPY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB203606A32D;
	Fri, 18 Dec 2026 23:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB203606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RyEVjULC;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=GMxWloPY
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIMjeAu2760462;
	Fri, 18 Dec 2026 17:22:57 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=D/7Gpe9J8HWrg
	82N0FCXXFv56LwZajLpezFj+xq4feU=; b=RyEVjULCWpD2gKgdl4HkF+8wD0t2P
	L8bUtXx1VpGPHK13PhXUXb5CsU8AddEZEM6uXeqeZ/PAD7RZRjyKTA1eCbUFeQJQ
	onLxCQ8zNPBJSfeLYRKDCTzBa9BbfuuJnzjJS1KCJ1McF1hl+9MuZoudc8VsEfsW
	CYBjBY401S295mAlydnEZyl/uT1X2IHYw8qFtegpA+07IQE8067nS4frZ4aQj8mF
	mdDjshGL5PIBqzsTgrwjhgtmi4sW1VMwc/ypQltMo4iAZyyvScRcDaEmwvqAxc/R
	iqM63YQVopjRwaeFA3m3ID7dZffYG12yfL9bBdXvCCKbahD9Vl8C3CSpg==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010042.outbound.protection.outlook.com [52.101.201.42])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jmtr4e0jg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 17:22:57 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z7lt+2/YXXs6sn+2kRSwQwbRBzkIFyn6eASHf6u3c9rRQEHrfiSuewBjGIgs7Q0zCzPMep69ShpIXev4gGdVD7speZqrrJqErZP43HtThWmm2Euj2NsX74R++D2HAPitzAuZ+mhcTJt/vmoMBochJ/0YE1mHFKBOSq3/NrofcR7LtSKgbLrsnV3goyJ5NJKGff21wTRMchbFANDZ/aXQtddy2cBdBJA8LRUsDonVPDW3kSVxnPxRhoYbTvNo5NMBvshx+8Ho12ghKkUOxVS+ZUNBtu5ru4LkMjVFenLblz+eZjiZU6Xkqq+8JGeBO9g87omBIOKnj/rSCc6Tw/zBKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D/7Gpe9J8HWrg82N0FCXXFv56LwZajLpezFj+xq4feU=;
 b=BqOZ59zaRwbf94NDRDPVAIiDjYzmoxdKAVkFIus5NVJnTPaL511XqXNQm7kOngGe8pwK8+t+pQObpmo7axB3Ztt6TVJSmGpAWOp4bbDJM57VNcezl8RLO2WC3kRxngVGuAfcbyJde5C0SMYy4ECDDi0ypb4zdVG7SUkIdP5sv+MygSkcyoELT5ga+/QBpzQPQ0WnM+l7QJVa0hKiN3o0reKC263bjbmZucX0fnZWL4eYchsRZqVtvFqKZ1B4VLyZTy8v+vv0WsdEYac1MKJVM1osqmA+6GBJY5J9l7iszMmxNDDdb3IEqdgwDC17ZRoQTS0C1KD9jcgo4pn7P216WQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D/7Gpe9J8HWrg82N0FCXXFv56LwZajLpezFj+xq4feU=;
 b=GMxWloPYKpXesOerS+ts7vmdFR86uDihYiY8M11GYrDS5pA/AXeJ3RwINoQjqR7ccKTqqDUs2NFtTU1Nd4kLvu/apEfJJqDO5hUl8kruXlGZ+aYGHm3W0lTR5DU1QUfhCFCAVr9qQhoM/q/ioN2MEJYiIxuaQQKRtjpbYFWB0Qo=
Received: from CH0PR03CA0082.namprd03.prod.outlook.com (2603:10b6:610:cc::27)
 by BY5PR10MB4115.namprd10.prod.outlook.com (2603:10b6:a03:213::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 23:22:51 +0000
Received: from BN3PEPF00022BC6.namprd05.prod.outlook.com
 (2603:10b6:610:cc:cafe::ac) by CH0PR03CA0082.outlook.office365.com
 (2603:10b6:610:cc::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 23:22:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN3PEPF00022BC6.mail.protection.outlook.com (10.167.248.219) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 23:22:51 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 17:22:26 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 17:22:26 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 18 Dec 2026 17:22:26 -0600
Received: from LT5CG31242FY.dhcp.ti.com ([10.250.163.69])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BINMMYU1172073;
	Fri, 18 Dec 2026 17:22:22 -0600
From: Shenghao Ding <shenghao-ding@ti.com>
To: <broonie@kernel.org>, <krzk+dt@kernel.org>, <lgirdwood@gmail.com>,
        <conor+dt@kernel.org>, <robh@kernel.org>
CC: <13916275206@139.com>, <devicetree@vger.kernel.org>,
        <linux-sound@vger.kernel.org>, <baojun.xu@ti.com>, <k-lu@ti.com>,
        "Shenghao
 Ding" <shenghao-ding@ti.com>
Subject: [PATCH v1] ASoC: dt-bindings: ti,tas2781: TAS2573 product link
Date: Sat, 19 Dec 2026 07:20:48 +0800
Message-ID: <20261218232048.1318-1-shenghao-ding@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC6:EE_|BY5PR10MB4115:EE_
X-MS-Office365-Filtering-Correlation-Id: 105245f2-1799-4450-b315-08df5d5dd5db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|82310400026|1800799024|36860700016|56012099006|13003099007|18002099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ICkO49PY4sKDXyQJxUXpbLy6PkQEL/1aSEwEOYxLVdru7b4bfY2DKBlaR+Y6wjT24CCCYWx4CQLEmUYOnRGQxUZjJG7l3COgyz/Pdt4yUXesCi81MjPVP6Ustqav18ZBwKUH3xM8GtlDW/KLCXRU9lMXSECrPogIXJOcBk/V7h6be5DwkOy7+1pvnswAqZV82i9Phfv2eLsJeAocS4GyTJFy5uni3ssRp/vwOILj63SO3kuFyS3r9S6+QPmVjn8ewMMDhVIveMOpFZrBqSDEvuRv0fcdusW0VwN3r1vrN4b9raBvXiFH/9d7EXvqfbLG3tTtEajObOc8GddgNYct1LGS/TKHT2TGqZ8fll3y0u/wL2mbwQ5pCxEFA80k8wTN2VWjdA6hiX3aouHTJsy7DXTCzbu7uAad17rYmq7cXDtkA20JnGjc0I3W4VnJHs2g3hQcKDJze3e27dnGwshIWnJOHb2vEPQaln1UXO5gtB44blCFFE3yWIW2QobhLwYMmoGvEF7/I6PkbwHHG0CQI+iIfGBwo8vxa0MsAlDIb17RxnZ+uv3dZZhJ+0RMSJaoKi9Pf0rtyp3zyRCoyfFfcMtOXc+Jzwya98KCRGNYck7QkVYvms40dht/xKnA7DijQqgWeqJPH+x04upu2dHzABhbzOvA+/I5u+7IEySXNFt3+lYi7Ql45QUk4FEjYxWC/3eNek81q4v3Vbh9Ih7S/A==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(82310400026)(1800799024)(36860700016)(56012099006)(13003099007)(18002099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1IzfyO1AySDjEmHqmxF3IPZhvpztsJqL+y5GFcNz2bVuzggXI3Fx/y5MPUl12+LwU7TwqtZylrWtknAa6sFFUwamUH3D0t14ikf7+1igWy1gd8ZayfHTdC6WquPMp5LbKyAlUpHhDmfqTeZtF6CvX0T7PHHtC5zh/vBZO4aJ2MpMObQ1DUkOr2luMEpdynfepkpbze6/ojDKAiT069bEUgLwHMWyv05oqbMMBg4P1xMvv+H5tgE6nw37UU+YjJRt4or9rZNfSpMDaAvfWz21YULNMFhQ5vaNxfZreToj+vGEmY1yDZ0UXjNxtHeo6mUUbSA4FsMPdnGN4XHykWEQjHXvP+2rSeNyABQzUTcIwpFbUkS+oxCCF9Q99B6beEgwV0ixKtlu3Y/MPYrvxDmAzneal+cO0UM7bQVDC22+aLjJw7//zA3N7w3v46CA9+cm
X-Exchange-RoutingPolicyChecked:
	eCAEXPU3uZUTvRPgaixoqB2ROmIRCasbs7xpjsALlY0rV6ZBZyhRV0pR1Mp7uroRDElmdJ7pad5y1BjFWQWy7d33fYJWOT0D5pc2NeghA7hCzqCpd1S267XqUf0Svv8GEM1WOmGzcWkBKd3TmeyX/M/CCjIQhG9qibBi0opWAFCXEUY/Tx0AgpTT+lTwxCKUYizgpV4vIGNumBMegJugOlWjnZ6WkzDiU98m6R17+h5dvFebawEOswdRw5x1PqJIJzFCJENwYoXH2QDlcU2nYQGdaG1LoylXYszfC03fttuD1HTt88HLcWLUPoLE8iSDm78lMHDeVjEopG5IxV+Ocg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:22:51.0064
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 105245f2-1799-4450-b315-08df5d5dd5db
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4115
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MyBTYWx0ZWRfXz2RpuZv9z3Ff
 lJy5O1HdXfI5/APxB9w1lOFhVFff1IOwsvLVeOpI9GSsffNWkVIVH5HN3Iw4oB2qYPD6JcAkT10
 5NUAO5p0lv+KEceTRwk0Zdz8D0GMm0Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MyBTYWx0ZWRfX8fVJQR7AYlip
 lB/YWevgEdyfBNSAqv2/xYPVF1ZNG4K1UFdEn1oU3SxsxAFkPRvaxZ0mK6NSzu9ktLmyLQyXGuc
 d4KTcF/0piqWV5nSIG8jO7fJp2W1TImbGbG/WyzpszfDslHMG/gCcQ8u3ePGYGm4KLMMfKdqSxv
 PW0FQXIufvxeEwsE/g4kO8ubrFqeL3aHTqlSIB5kMLcu20+8GcubyNy4SdAQl2CTDMbyylTR8Ni
 gBUvtWqQV84AmNygSYU+eAIkhc2/6JeF6W4O1LhjHv7bLvPyn79mWqTwAl9IV+ElgOSlRFxKIIS
 5owFa9DPt+uCytnPgRuS07CSRpCslzJlMkFO9i1L6ZPpx/axCVnfqRxd1ADbFgu9k3SFzFgvPMq
 ck5YxXG/cfz5tbGQ7xKJf2NloRurz1N2LdUFTZZjzRYmioqsKuCb11ynWV2/Wccq/5kMp0e3F7F
 Kxuk8rMSoCyCrYTAEkQ==
X-Proofpoint-GUID: BfQUcEgGNkOFKWzUsvPI-EgSYKHqO8wB
X-Authority-Analysis: v=2.4 cv=IIuXmQvG c=1 sm=1 tr=0 ts=6b25c051 cx=c_pps
 a=/Dg/agRq+0IGp9KZEOxzXg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=L_S8i3hiZHOHEKc1yIIA:9
X-Proofpoint-ORIG-GUID: BfQUcEgGNkOFKWzUsvPI-EgSYKHqO8wB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 bulkscore=0 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180093

Add the TAS2573 product page to the list of device links in the
tas2781 binding description, so the documented family covers
TAS2573 as well.

Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
---
 Documentation/devicetree/bindings/sound/ti,tas2781.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/ti,tas2781.yaml b/Documentation/devicetree/bindings/sound/ti,tas2781.yaml
index 00282d7c493b..b9c7ce341bc4 100644
--- a/Documentation/devicetree/bindings/sound/ti,tas2781.yaml
+++ b/Documentation/devicetree/bindings/sound/ti,tas2781.yaml
@@ -34,6 +34,7 @@ description: |
     https://www.ti.com/lit/gpn/tas2320
     https://www.ti.com/lit/gpn/tas2563
     https://www.ti.com/lit/gpn/tas2572
+    https://www.ti.com/lit/gpn/tas2573
     https://www.ti.com/lit/gpn/tas2574
     https://www.ti.com/lit/gpn/tas2781
     https://www.ti.com/lit/gpn/tas5806m
-- 
2.55.0

