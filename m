Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796376220;
	b=NHViIU9AGj9GivLcBDMF8nIkqeEPe43VT09ge2p7n+1GdtWSBJ3c05qlyh2KRxjGHc2v
	 nb6pmiaU98hjIbTDQr/+3/+SQUMe0EybBc1YVj5tck0ustdz7HMjjuAQzFXSWgOQcuuAX
	 YZtrNkBzgo9HRiID1Xxytzh6K9gNnGkI6umfjbngSO5kfhk7llPUekAaftIG9j06j6vGe
	 WFwgxUD7cu/JkLmgHgjA57FVaQzkgEjDKCs7Git9lt/MBJjHorNgNyh3JF7oWG0IxsDhd
	 i+XDPKvAnnbSNCSDuJjtO9o7qp2rjxgxdKshITcEmLcD1RbqIU5cygvX1T/k6xVpXuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376220;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=x/MIaxSoie7Z+JbtIAqQ1cWqY7Jq5smCPpsYc7qPoWM=;
	b=RaCJruuxu2r3bAfNUYpUiXHHnh4dbD6cMSWKCWvJoIKB7yFhF2AEGAtMpiNusFidjYas
	 VSP8D+tFs5LR8mT6qbldfR3DPR+S5BFnAJVaQHKZfh4L1VLJrxqdrJPuIa49mwC/Txbq6
	 azgXcSpd6r9ZiJQ/V0dAhugBEk+woslLkCpaaCBoOx1NwiqG5aVvRXfA2ONHGm94CLUes
	 u1C5x4QHOpXBQxxmKDgALcVLTz6y5RupqjDsRb7mVlFPwuK36rILjPTNzgB1BSWt+4sAR
	 MTmMR5bDNp+sh2BmmeWWrkDCB+QMypNTxq255IzxfihoEJ3eodZUrPjUfheUzMLiKqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=eP+j5yI0;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=fcR6GN0f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BDB606A322;
	Fri,  4 Dec 2026 09:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BDB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=eP+j5yI0;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=fcR6GN0f
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B48a6nQ1387380;
	Fri, 4 Dec 2026 03:23:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=x/MIaxSoie7Z+JbtIA
	qQ1cWqY7Jq5smCPpsYc7qPoWM=; b=eP+j5yI03js0O6A85C4nhmbzyiArqB1awK
	3OTUY+dwYevazc5gcpxzbAo2ERM8ZPtzXpqsbENFa+SPLMalunPO1CSrkQ3ysxzr
	fg+yhG7WKHHDJcOI8PW+iKfNv7hOSc1TOp91krzdGlI5Ra+1p+V18WgFkyZwDqiu
	LmwdkVK4FWLiM24nhcqNKEB/n5FviRgP5jOdGttHFP+A3p/Tlv8ThFdMvKbiYxd6
	PcN0kQKLopgxUHz0vSTfCN1eV+mwPDCkMeIz6TqOXkxNqLz/QlAMamP9Eory8FBb
	3X6U3x8i2mr3eDr5bIJydwU2fyS6xCC+C1wZVX8Dpk+9s72kvONA==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020106.outbound.protection.outlook.com [52.101.61.106])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jbq970772-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 03:23:36 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m5FwIlP++x3prlxi11rFGvj5L11AebWLxgb02QTJW+di7hrYpnMurrnt6ivqe6O5PP38fAaJy96hjGNaCWchPokXsNmvjv5qTZ5yF2RsqCuxrnzWPCgoHiKJBK6DLFecrdDHKBPgrSOxablskZI/Y9vFLhmki3IYGDW6Lj3psyZhBcmfqohSWjbOGc2vuUtJLYnIwWQd+gQoXwGy/TJ+9qZuq286dxb/mmbDJ4qXfOSHgCYNmpRK9CCRVlosff3dUEz2JRIlCPK1xB+WXbpor8lwBvp7xvf0RzNEdj8A6Oy9JW5drHL+Y2+ewssO3eLycJViWAhWQ6Df66ywNirzvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x/MIaxSoie7Z+JbtIAqQ1cWqY7Jq5smCPpsYc7qPoWM=;
 b=m+W+deNb4XZkpzOeKn/trjVmsKxA9VuV3DIh8Ike3r1GspLNnE7UDYlehKjYxAxGCqPNzXCitXdZu9Byq0xrEBFR4uI+PyHZOGdUkpmi17wHQwShyjy0ExHJpPN2Ow95X4QRylTecDsaz9gTdyxDJp1ZSFezRbr3aR1JmOa3f2FKGWMO56Bit9jDMBK0I+ZNpPRE5FlehZo1PcveFDk+ux+mBbAzaDWpBCUQM6PazXDyq5u1M6AlUnJApPXAHUvltxsADIrlhdkumv3MvDJ2HeCP6yEVniWO3GyOqhfqsCTkDXa7bboQnvgP3x/bLYsoV/UuYumTw8OXouO1b8HVmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x/MIaxSoie7Z+JbtIAqQ1cWqY7Jq5smCPpsYc7qPoWM=;
 b=fcR6GN0fZNSs8iSLJ5H/5geFbhodmZuDA9CJg6SQAN1CHz7BA3n51OEimV3UAaTeVgoflFLNT+ByGrRIt2+JD+Zg2O74Eh+9mCDbYUStnmGeb80Mtqu+dOPL+/EHiwPmqn2H0eQi9PzdSlNmJxiGizLzW+yh7L7QcFyOtHWte1c=
Received: from BL0PR02CA0051.namprd02.prod.outlook.com (2603:10b6:207:3c::45)
 by DS2PR19MB739360.namprd19.prod.outlook.com (2603:10b6:8:409::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:23:32 +0000
Received: from BN2PEPF0000A991.namprd04.prod.outlook.com
 (2603:10b6:207:3c:cafe::84) by BL0PR02CA0051.outlook.office365.com
 (2603:10b6:207:3c::45) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 09:23:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN2PEPF0000A991.mail.protection.outlook.com (10.167.248.138) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 09:23:30 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 89008406542;
	Fri,  4 Dec 2026 09:23:29 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 6F63582026C;
	Fri,  4 Dec 2026 09:23:29 +0000 (UTC)
Date: Fri, 4 Dec 2026 09:23:28 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: fabricioakio@gmail.com
Cc: Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com,
        linux-sound@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: mfd: cirrus,madera: Reference the SPI
 peripheral properties
Message-ID: <axKGkK88tv7AlzxK@opensource.cirrus.com>
References: <20261203-madera-spi-props-v1-1-5a1d8e3d5289@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-madera-spi-props-v1-1-5a1d8e3d5289@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A991:EE_|DS2PR19MB739360:EE_
X-MS-Office365-Filtering-Correlation-Id: 892149f0-d87d-4c54-d0f6-08df51e84323
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|376014|36860700016|23010399003|82310400026|10067099003|56012099006|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261026121527099003|18002099003|16102099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	6s+PJJ1n891sWXiKUD7VkZeEQFRCFRasFOQVtpUnqBKL6GzUCVNsGOaW4j606gbVUynqcHIc1pFPtLmZn4ytnVBH5yS9GHzTeLLVwZVnWwIm1xrrumoUmwmIQ9/GzpXXEADZ/niHiHIvQt+jYOahf7xXXS/vi0EyG1Qd2YBYFUiYo4Prnygz6hJiv1YsxZbUlwHwuPUHWEXatR+/0PMUfvWHsf9ouR3z3gFD+0kw63LSskMO5+Vyk3mNjnkyD9rx/JDpA0q2nQwqzEZo8bl4eDH5A6MXOzBDtXtzWgImnaTXOrxJIFjHojJcmF2jCFvYvKGrrLZGXwt1tPXOPI0XawOnNWJ7pbyndwKNX84BkAQxpfCJKFjytfrtMLYZO/iweearfAEOUDmVZQnsFchuw3ycSuzqjWmT+UR2XOWx26p610Q+cV6Ag/bf0e29SJ46wa/CPPphz2O4K8d0MJ080rwir1QGrP6uc8tsV2QAhhklNFQ8rnE2DNwlpL0gtxH5IuX9o9MPKIE4977DIZDBWdXdQaFU5uwiWY0f/JEYek+QtovIyvVZGAlyUon6Di/elb08tbLZk1pZBpKcbG5aRYd8OoxoQknPb9mVR4TeW1kdwFhrhZWNCSLoNFaHZ+OP+8hvlUMzDxrK/ZLEYb9Aw0HLeB5Aj0ySDfqGiybeyIPQnH6InQKLsoM33dk4kBoF2au3HqJn9lnvtrE2Wg+Smg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(376014)(36860700016)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261026121527099003)(18002099003)(16102099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rsirOGl31JGECDByH7TtcnXMVO5RaXw2NpE+JQckmoajYTGfoPAyHUp3KFpcUaHwQx4jSFXDPy+yXLauNAOpD7sA5QtdZe030gkPp0UQcel9CU+0pCk9tRGQFKUr/L+/X2aCJfBgClgGQ+HfkWpSLAegbY5QUK6ktaZtE7qwVyBlBtVvTFelOjPTdWc/C7nxuBzWpNF0/v/eLjPIbY6xRg/Qe5rqWzb81fCl2t66anemF+pQrIDDj9EjPJ10+O7ddATkUl44iRFi6cCQcyxK/5Kcu9tuBcsuDRKrUXuBBW8pwNsnPM0aG2W0kVyVNc/Xbe6wcXCAiM3Kp40yVd9zGjY0V1oo8SZAjCrxcK/7w+YRWpfppWK+LcPDxeFV6WhhldPqqislVUQzGhIbuo5Y/FOcGmxJRO1lkqZTwjEj5uyJLxPVW/HyJZnLcGKW72h1
X-Exchange-RoutingPolicyChecked:
	oQByRI6NdL7EtT3qZKfbj0+zwi7DqUwzcrBkHr0cgEcVUj5Nko7VSiR5CmsBiOLR3GzksIv8OFfILlHQiqca9b92qqaycpoWzjF5AhRchceJOErBnTEt6cMWBMS2GyLn5i3HU4AhzlWGJatatBEB4Lk68ZyjgQLhi7TFN5Pd70C/4MJDpe1uHCdlmV/ruZiBNUSb4nRuvnD0vD5zLKYdwu8qZRZh9/HFkHjVY7ceIKR/r83Bnrc9NGHgqRrmkbS08IK3Ql+cE4Ugp5PMPmY5f7BhjnAvTTuLA6d++Yc9WeZPw8rtEF5nQSwSSP0XJ0+iUtjp8Hy7Xi6yHDST2Qc8sA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:23:30.8450
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 892149f0-d87d-4c54-d0f6-08df51e84323
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN2PEPF0000A991.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR19MB739360
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNyBTYWx0ZWRfX6zayVjyLHIHe
 ILNwtqxggJA/ypxaUQR/ayHFRSaW+lmGz2tLBZju96MXhGq/VCZEyo5PrCWGiYnfb/SglXjieo7
 aDlWigScqPZPcb6xo0ZQP5bHed9ZtImCmt/z+aKOdCbDwRLMk+ENg+dqthz1Rk43zfzRCxHYLps
 +jX1qzTTgqOprU0crerz5Vv4YlB4IJBex9D57BmwXxGo8KweJ1M4M6GJGQWzJnRJ1YiK+Vq3jMi
 eOFAmX5VaWqH7b/CQ2508NmxP8hP4/+SrroZkPLV8hzwCiINHIJqDrflJN6BCBHm9jW+tKpmwev
 5dxeqrZIQKdpcuf8iI4gUIGwZ0II2LHtQUvbC8fIWHdHs9w1DQVTklyS3t4W3ptnO8EIApOtNMH
 8hEfRTFk9N5jqDtEGcabaE4CAumAhK0UGxSmUHqJ6hF9Zc71cMohftVx6BzotOGSoFl9yBqhzbK
 ZVI8x5RMw0pojhcEn/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNyBTYWx0ZWRfXzmcYI3Gl77lH
 ZtBdS5WyCDmAId9EnxHqI5PItGATHx3DSUQ1oZEg7xg4n61PGwGc1fnD6ZxAQaJmIFxhNa5gSwE
 KgatKFp3ihPIYFlAuUKou0Zt9yOC7ks=
X-Proofpoint-ORIG-GUID: 2i9YC-6nxx8wygSSH4SCne8rNFzlwbnh
X-Proofpoint-GUID: 2i9YC-6nxx8wygSSH4SCne8rNFzlwbnh
X-Authority-Analysis: v=2.4 cv=S7BMU4sP c=1 sm=1 tr=0 ts=6b128698 cx=c_pps
 a=X0tkg3G9SmSAvlwNIS9bXQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=mBhszMUYNp2kywQBRXkA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Thu, Dec 03, 2026 at 10:30:06PM -0300, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The Madera codecs sit on SPI or I2C. On an SPI bus the node carries
> spi-max-frequency, which the schema rejects:
> 
>   codec@0 (cirrus,cs47l35): Unevaluated properties are not allowed
>   ('spi-max-frequency' was unexpected)
> 
> Reference spi-peripheral-props.yaml, as wlf,arizona.yaml does for the
> Arizona codecs.
> 
> Fixes: 2cb80529811b ("mfd: madera: Move binding over to dtschema")
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
