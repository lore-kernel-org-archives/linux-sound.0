Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162946;
	b=bXUm8UZr0odSngxVdKsG+Zudmhavh/Kuq75U6Aicjj7NYWKDtblpRwAV6gjfdPBOx6wR
	 2r4roOqB1XG38ucrxrwL9G3W33wUSu6Y19aoqYt4sQqjZ1BAxbJYzr+dM+xuW7G4rgvi4
	 pzPFnrrVO7M2Lp0NxTJuR2PIsrpqJLeWlg6xfE8t8GXMZYF9DxOZC0XyuIxaEk2aiSGxX
	 a6/c2EX52mMDRHVQLnFLb0NQyhyI3uZDAatU0ToOiH8HBK1QkQ7ZtA7EpNQmZaFPlILiZ
	 ckF+WBTxe3+wZwbWHlcHPDRr/z6+UHZ/wIPQhHzOgrGZGyzcqt2hbpesIrljKmDNMrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
	b=mrcHaukap/8jeXhjGfkDc9qwQOyeJiHdovHvBBJMiUqCjQ41EcPOlA300BjFzGnDxTTi
	 txlnYGw7hj19745EC3nZ0RsEi1Gez6R2OsU7uzqCSDcESonv++WxQKwCpf8YanQNNTdbf
	 x0NT/tjA3WdlFEu02aROs0YR/qx5qHf67+JwzkXyKb8t90jWR2kMizxFY6Ft6bR1werEd
	 ZVIm/zgAwyZHVg7ltGRvl6B290AkdXLrf6x3ZnHa4fd7W0E9P87LTXqkrDuiBDHSolO9C
	 Ri5tzZjmlSoFy20U1bHZDyRcN+TeY3X3f4pbgNJEMdRTw0LPPwnOJn9PT5Y6LKOMjhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EhmcgE7h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMg9BkG8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636F2606A683
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 22:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 636F2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EhmcgE7h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMg9BkG8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J14AW627663
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 22:09:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=; b=EhmcgE7hYn4NzCoM
	O4959upybaZvfvgcFJLDSkWp81eGDuYwlLv1MsmP3kJULScwHLkDp5yIUVJlRwOo
	mYbKpAUmEirpcZzmQc1knfYeFvdOqIkOLHfyiQO8dkAvCwTtB+UZwcqfK0t3WwAH
	yVlqGhdqp7ocQ3BrBgQVIDxRZ/c+ujwhzShUH4QtB0IPHYYlJAtH+MsWXOS0PUzt
	YzSnK02jXGN1UfugerL1U9unE4rx03jVLuK+gj6k19faBBcEyv+yTP5F4+uooulJ
	NS9x9prADFBCseHPDn9IK/dIiYUXWBcVB5I+9xnNMxvgqQPMI0gKWJGxXbmSR0ow
	jY9yHw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7are6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 22:09:04 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso18098413eec.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796162944; x=1796767744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
        b=JMg9BkG82GikG9LXJZZE8hlDtNO68GFkgg/TZb2w0jMCaPoX2BmmeNudew4A3wNXui
         vHwssNqERw+xyUikLHhogkCHxDbNHvuLMb/NbiS/xn00J+AGP8NEqulXTsHnc6IOqy6W
         GVxHOZzr1aSqr7fn0M6W3uGlbJmXN4kqfcW1dr++nF5XublHemAs6JnalchzCw7CyKti
         BDl2qx0axfRi6Aa3eQdhAOk2WIFiZqHK6Vh/WtwZhzB6uZxzvCbcYWeD97sV6p+JkxkC
         yxLhuWrXJnOz6vXvn10gN2g2eiKBud0RTsrx7L8wHl4u+fMuxe3YR9cDqM5QKhRg9Lnu
         CWLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162944; x=1796767744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
        b=Spo9sj0uR4qwK0CHHvzD8CvMx/JsyOK+JXYftYhhsjTMh+cCXEtoM7h36PID7Z9fiX
         6wl2Urfx0wLimk1ZephZjw9fW68Z8Kj1D1s3g5bWMw47mILvRvUlXnLBtmxLCmS1CVtL
         JUjr93a3UzqccWgDYMp8nXSQIMzd0ggoHlNQo7HUNAFOkxT3ak5WQoRkgTDMCJWND/01
         BOKLWMnMXr+dASi5yc/FOm9qMRSQ+xNqI2YN+wVwHlYAUPASkPIMjVyNKGbDaVA8TqNR
         QZVf/iSWaKdrQCxekSReG3GqymToMO5hUaVk9eCF+4NBpckeDuWxnd98zSfslVNItoed
         yGlA==
X-Forwarded-Encrypted: i=1; AL+hErGINIIjeW36A4IYQZLHXEPmOLerdfjF3huaY7vrkbFapRns/QzIQQfPD3Pgbs6UIzmrVVz+KU7IH8fQ6g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+autElEuSWbH8NdJK8b/Xt+yOdwSKdFBgouEk7xZIPumJ9Jofa
	DyoUhJOEEDXEXyd0rXJ76UTnv3JAOmhroYjHmXlkzjBnfxAVlMG9OHbhHe7Erti502TfH71ty7d
	j7KDfOm+0IdkAcXIucHYddHjLHhhtTupzAjut5EyGu+X1mKrk4r2kpaI1MCmlp82zmg==
X-Gm-Gg: AZFdTZfWrr9wLhn8ktVZIMjhgVeQ1IDXAuSFAteyqR905IBgRNBqqiV7jKx8OKP4rEZ
	fZCNJBsdbG4cPa+sO93OPTPmYD/FVw6Ux0Mdvl1FPYFoFMqfQWhyxRd8i5vkUVAgnsoXtwSgP7H
	huVUcWYUdm7KJ7Bfp4Dn2dAdsus7vB9idMzoZ3n2sy37WpfN7F4tNL2WGgf1lJr6uXgt4GmfYCC
	zp8ToO//vYewwFiystuOguwTHgb1DPmyudHzzM6p8xGk6yLP+yDGvzwCxxuOrvpFt9G88R4G212
	kFmgf8qqZIvshow4VvwpyVlVHPMGYNrtUCs51vzgOrS26iGR9BlczAGALYh6YNhMNKgE5raSiLI
	FL3P6RLR1nJLtuu7DrTjwia59ObI2AapFd+s/Rz7rPBV0Ew8ktBtE1eZkVMcfrJBzMFOr/NNDIM
	XiW9abb6qzS8QEdabsutRmHifo
X-Received: by 2002:a05:693c:65c7:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-386cffdd34fmr18431827eec.5.1796162943734;
        Tue, 01 Dec 2026 14:09:03 -0800 (PST)
X-Received: by 2002:a05:693c:65c7:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-386cffdd34fmr18431806eec.5.1796162943160;
        Tue, 01 Dec 2026 14:09:03 -0800 (PST)
Received: from hu-wcheng-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm38279881eec.27.2026.12.01.14.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:09:02 -0800 (PST)
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:09:00 -0800
Subject: [PATCH v7 1/4] usb: xhci: sideband: fix ring sg table for sub-page
 TRB segments
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-16k_offload_v1_b4-v7-1-ad9ddad2530d@oss.qualcomm.com>
References: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
In-Reply-To: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX/vZyiS34OcLP
 UioxeuE2/6PkyL4OErDqMWeyhWaXC9IzTtSV1cGeP909UA1bCGeM1+3++pWPs6zX6XIglSJL+sz
 zucWT6SDLe+Ucl250AlMCMfz80j/xuTBabhAxiTFSjIBkn34FFyl/qohSqlg4JumBHLf4UX7E6w
 0PK3j4z8RsUmY2jOhq3UDSEaBFyHW7oVWBPP6mk2JoKQ+MxzV658clD32WIi6n0Wigo4KVdRgyR
 DIZFk7g8PrqfSxOsSQa4BptQJREbbkEGhNHLavlBP9foBqZWeO1zVMtQeHEc6jeWvoYEqjcjwP4
 SwUU3AWlv16btDcJ12UzIKp+fGSg/kN22TOc1OEe4agyY4AhS7RPvrY4yAAatGba/V0W6UV3i70
 q10whh6n1ZMaWJYZ5AfYA1TPJmU31RSM4TbYdEHPtMkJFK0old2ITMhHpqb8CCRTMZijQ0qLg2f
 wJwgbr3UiqcdRmHBcgQ==
X-Proofpoint-ORIG-GUID: 5jdP0soCAgL8XrHXIeuZjQVhbq5yYyg3
X-Proofpoint-GUID: 5jdP0soCAgL8XrHXIeuZjQVhbq5yYyg3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX62P6nTqZa2hx
 o4fBsDxCG3EvLh02zlc45pliYaGJVqK57lgPSy7PMO/DCHBE4aGz7aIN4ITaszGmxGs92xqI3WG
 TPCXHsChLlg/vwYRKbQKqhIOJKwtw3g=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f4580 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=zbI7ttHqI6kfeEXDPioA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010088

xhci_ring_to_sgtable() populated its sg_table via dma_get_sgtable()
per segment and sg_alloc_table_from_pages(), both of which only
operate at whole PAGE_SIZE granularity. Since TRB_SEGMENT_SIZE (4096)
can be smaller than PAGE_SIZE, these helpers describe a full page for
each ring segment on larger-PAGE_SIZE kernels (16K/64K), and cannot
correctly represent segments that share the same physical page.

Build the sg_table directly instead: allocate one sg entry per ring
segment with sg_alloc_table(), and fill each entry explicitly with
sg_set_page() using the segment's own page, TRB_SEGMENT_SIZE as the
length, and offset_in_page() for the exact intra-page offset. Walk the
table with for_each_sg() so this also works for chained sg tables.

Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a secondary interrupter entity")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
---
 drivers/usb/host/xhci-sideband.c | 80 ++++++++++++++++++++++------------------
 1 file changed, 45 insertions(+), 35 deletions(-)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 6f7712f95033..35a7166aa974 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -8,68 +8,78 @@
  * Author: Mathias Nyman
  */
 
+#include <linux/dma-mapping.h>
 #include <linux/usb/xhci-sideband.h>
-#include <linux/dma-direct.h>
 
 #include "xhci.h"
 
 /* sideband internal helpers */
+static struct page *
+xhci_segment_to_page(struct device *dev, struct xhci_segment *seg)
+{
+	struct sg_table sgt;
+	struct page *page;
+
+	/*
+	 * Remapped coherent memory is in the vmalloc area, where
+	 * vmalloc_to_page() finds the page for any offset into the allocation.
+	 * dma_get_sgtable() could describe the buffer from the start of its
+	 * allocation instead.
+	 */
+	if (is_vmalloc_addr(seg->trbs))
+		return vmalloc_to_page(seg->trbs);
+
+	if (dma_get_sgtable(dev, &sgt, seg->trbs, seg->dma, TRB_SEGMENT_SIZE))
+		return NULL;
+
+	page = sg_page(sgt.sgl);
+	sg_free_table(&sgt);
+
+	return page;
+}
+
 static struct sg_table *
 xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 {
+	struct device *dev = xhci_to_hcd(sb->xhci)->self.sysdev;
 	struct xhci_segment *seg;
-	struct sg_table	*sgt;
-	unsigned int n_pages;
-	struct page **pages;
-	struct device *dev;
-	size_t sz;
+	struct sg_table *sgt;
+	struct scatterlist *sg;
+	struct page *page;
 	int i;
 
-	dev = xhci_to_hcd(sb->xhci)->self.sysdev;
-	sz = ring->num_segs * TRB_SEGMENT_SIZE;
-	n_pages = PAGE_ALIGN(sz) >> PAGE_SHIFT;
-	pages = kvmalloc_objs(struct page *, n_pages);
-	if (!pages)
+	seg = ring->first_seg;
+	if (!seg)
 		return NULL;
 
 	sgt = kzalloc_obj(*sgt);
-	if (!sgt) {
-		kvfree(pages);
+	if (!sgt)
 		return NULL;
-	}
 
-	seg = ring->first_seg;
-	if (!seg)
-		goto err;
-	/*
-	 * Rings can potentially have multiple segments, create an array that
-	 * carries page references to allocated segments.  Utilize the
-	 * sg_alloc_table_from_pages() to create the sg table, and to ensure
-	 * that page links are created.
-	 */
-	for (i = 0; i < ring->num_segs; i++) {
-		dma_get_sgtable(dev, sgt, seg->trbs, seg->dma,
-				TRB_SEGMENT_SIZE);
-		pages[i] = sg_page(sgt->sgl);
-		sg_free_table(sgt);
-		seg = seg->next;
+	if (sg_alloc_table(sgt, ring->num_segs, GFP_KERNEL)) {
+		kfree(sgt);
+		return NULL;
 	}
 
-	if (sg_alloc_table_from_pages(sgt, pages, n_pages, 0, sz, GFP_KERNEL))
-		goto err;
+	for_each_sg(sgt->sgl, sg, sgt->orig_nents, i) {
+		page = xhci_segment_to_page(dev, seg);
+		if (!page)
+			goto err;
 
-	kvfree(pages);
+		sg_set_page(sg, page, TRB_SEGMENT_SIZE, offset_in_page(seg->trbs));
+		seg = seg->next;
+	}
 
 	/*
-	 * Save first segment dma address to sg dma_address field for the sideband
-	 * client to have access to the IOVA of the ring.
+	 * Save the first segment DMA address for the sideband client. The returned
+	 * table is metadata and must not be passed to dma_map_sg().
 	 */
 	sg_dma_address(sgt->sgl) = ring->first_seg->dma;
 
 	return sgt;
 
 err:
-	kvfree(pages);
+	sg_free_table(sgt);
 	kfree(sgt);
 
 	return NULL;

-- 
2.43.0

