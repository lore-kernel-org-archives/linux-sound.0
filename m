Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165807;
	b=PTOJbXQziaRFu0h9LGpIcYxexw+6MZ+1YjGDmWHKk7A2WWoDvttWO4iuWwf/KP9vY4fm
	 kjJTqkGPNMCMpaRCWIbO65N4+Iv08KZKYZZHJkyHghrYLSR/OGoq3nrmu7sfzoVfTdVSA
	 HG88AEzPivq8qJyHDN58tT9IdtGjC9FJ/pwwZbz5rS4TLJ/taU3b9I3oNQrxebQr5qjjW
	 oVz3O+g8Aa57Suu7F4YlZZPHejSTlfGOYDN4NRB5JWAVfQdc2MpkYc2jLAdKGNUYoO/4o
	 +nBS2uxzttjopXZKxsNXUGdT9EqTBkAvLFc6wc7wrIQZ7c2jKezysNFIrhugBzaRwZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=;
	b=sLvLCBVwR11FaZLrKfxCJvTvf2NzCM3R3nHbksrBtYJ7v3WWZPeY+YgjRycIytn+CG6r
	 lUu9Rr0Ld2YQIKlXkkoI/r/qT23ho9IAkdMSw0I6TSHee0Ls4ZwoLk8jrdgvDp7GJt5cu
	 BlkMtcHpFvU62DUnPrhWkWtDWWJ5DrA6bwnznHP5DTvn6wtl4HjLnXg4v6mT8HLCfZa9x
	 VoUKXaAz26R96sqLAEp80afQJ9ovq075qraZQ+vV/JQXEMT1LxTWVMV6ZlAX05xzUkN5t
	 slojQmjUHAtLGH8xnCe5JYg2+kcoJlmXTkm+bp3U5L9Wb+mEQvVsF+ke4tnrga6eVWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jSVe+Cvo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LodAVY/O";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FF6606A6A1
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 22:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80FF6606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jSVe+Cvo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LodAVY/O
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Jckk52727221
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 22:56:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=; b=jSVe+CvowkzLoz7D
	jr5fqLQflpJMmqGTWi2m8XUxagKF4J6vEF+kipNZ1HMMdoKu1tBOVmd5nrFHnpSJ
	dBblI/U8PySuekso/KdNfrV3xQeGZ+Gec+Umi+3HXb9b+dQMQSYmjsONO6qf0AKM
	8e4oqoqhZHZaZkk59ubRPUWJif1KGzex6QkIdQnH68qJk43o3x7pXKdq+u8v918V
	K7WTK7AlK/3Y3cw89eTvXiZAAHHDhwdVLBR9+/a1fEGxfAzhpfQfABGU4M5ByjRZ
	7SjGi2vP2F6VtzSRlpylUJcDLzLAkceH70ZSEGXLF1qcTkYvf6AgIsBxHNDFghXQ
	PaYO8A==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k08ka1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 22:56:45 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b592e9841bso11728072c88.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796165804; x=1796770604; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=;
        b=LodAVY/OuZ6k4B+h7+2jZtQnRuVCkgXXIVuPzeh8aBU1zhq8TRcAflgfpwHPhOmxqb
         d0i3HskfbfeC/f6JK5XZMMJHpkz+ER5Q3vmboc14lH0Y8b9AVwQWaByZornwSs8vubi1
         NtmksIWHuWuhmfzTmWRUNZ817c4XhF3ICsH0MVkC7UzDHJh2NNFd8mv9DHOHe3ZUV6Ap
         EPaDaqdxs7SWE/7KILdr5SSks06QXq1EOp69eyxjVDBkETX1k/9vDKZiwxLGzjDD2NxC
         pU9GcasWwhKuOzjtFft/6OdoTN++91Hqoxu0+nsoiMxPWyx0cNBz2I3sMXHJpl/IESXH
         eF/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165804; x=1796770604;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=;
        b=gQb5AYHHiVe4tnuQOCSJvt8qRLClwY/W7jD1FrFVOXoiaWER/qB6KukEW/f2V0QdmH
         Xol8BX0f5TgP5FqcuScw9cEY4KcpOr1A+wZ0JQUehmdZP2LoUv1BBeW6TETOYMNv3f0v
         N1i3EEo5W7SJM64Rga/ubyfrfuDWBI1Fyuoykzfhd4GVgAss+ZRCBLWrhE1Q+oZTJc8j
         vWxxHuwxFLAYUWL9YtfkupAU9y1Ps7Ekl3bkKYUyhDWwkKl3H6QojFdAoUrm6gaiD8Ql
         SaZmGzV3XNKv5cQkh3WcWzayBGBZg5aj1Pfer4h9MHRpwScTMA6QS0O0eVvGI6klzMcE
         wJYg==
X-Forwarded-Encrypted: i=1; AL+hErGy8XisVLm7qJsfqTvXTEb8KWr8Ks9s4PBiov5TpDDAdoQZq1EGZxV9Lzypcnvo+ohmsCV3jE05OVEKpw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Bpk26EyJMnG8G/dkjkjx2NUOpt1q9XS4u++dUdlkvRI1cvtsF
	VfGMOH3ppmdxWYyTGhq/oq94Cb1KTnFv0FZk0SxkchLORUE9Mr6uiIz/x+AIF0vFFnQFFqQ3wxu
	3YiC/NX0bMKHtuL+r0j9zCg+5tTR1fYYcF27rOKcq89mK0J06nAfzYrv1qGnPZg3zkw==
X-Gm-Gg: AZFdTZdfXZPp3asy3hNiJPDc5Ze9n2Uo7cBsJW+Jw3p5GZS2aeQJkQ5HudrcmUmzSq9
	fU2mMhC1bt/eftof9I4Q4J+8blmUGLnsQCDnyg84b73BKpbvJtdxbbAKcZysCx+28710PyNjfDN
	atmjCAyJUr1D2DiQ89HHGMPzDg8JRsvnUEHIJjeHtaFJa34QvhOT0gk2QvFKoIeR5aMJ65m+sQc
	KuAf+OBG388uWtaPlMyCAkLdxMb0KcVVh2wxjhnl+OyCRn0372stRNdvn9D1rc8+lYzFrj0AVAo
	C3NFkW/QGkt0tP75x5ymil+yXzRUzOlhJaVR+hG1cqxSJbPO9Ftqa8WD8cCsxt761z2UsGlxDsf
	PjTlHobFjjOYEx891pWY9uJG1W4I3c6KcG/FgewJVdrV86H1RADJ3H8gbeAQV2Yv6RhFsUu+4VZ
	GAe1f6bgoIOsvsGuwsNgnv9e7yVg==
X-Received: by 2002:a05:7022:3b8e:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5568f3283mr45631128c88.30.1796165804236;
        Tue, 01 Dec 2026 14:56:44 -0800 (PST)
X-Received: by 2002:a05:7022:3b8e:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5568f3283mr45631100c88.30.1796165803701;
        Tue, 01 Dec 2026 14:56:43 -0800 (PST)
Received: from hu-wcheng-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm85585069c88.3.2026.12.01.14.56.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:56:43 -0800 (PST)
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:56:39 -0800
Subject: [PATCH v8 4/4] ALSA: usb-audio: qcom: fix xfer ring IOMMU unmap on
 16K+ page kernels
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
Message-Id: <20261201-16k_offload_v1_b4-v8-4-aad08c457d7e@oss.qualcomm.com>
References: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
In-Reply-To: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5MSBTYWx0ZWRfX5LkX4cwtP7YV
 bfi77txbBT8rQ17cGAGvevvnRSiLjUdTtWw8I2+pboR2VlyFavcB3rZadOevVVQ+hYTpeBcQCQ6
 p0Oi1CIzwO6qTqRqDEU1U9Rf3HE5gAoPpd8ppG/7h0AYTh1Yanao/qYVFiYCgHNjbsUSr/JG2v5
 nY/+yOtcFcLdb+pL5VavvUg2QPkuFDfV9Ei3AeGdAo7qfntIe8bpi1jqUqw3WYwVxqHqDWDrl2f
 +zGsK9OSrzew8El4Ina7Rd2JYQDj72elJ68GmpkrJGwov7x91hxA1WW+wNSVLebkPyH6fI6dC1X
 bzOL4XVo/IFMstdIuLJeybyMh+4EihB8mp38jV/8yk/Eol9bUIVwiXJGiZT2dNg1EwcWGmpdY8f
 K+vNcSGpS2O79x8fx32kNFfmE0H/ap+QYFWrMqSyaFNZWOo3xGlm5UrKE7kDGqNyLSTk0xnRPx5
 U5FBuUUGLsJR0tL77hw==
X-Proofpoint-GUID: nqW0AaD4KfhoFm_6zMYsCWnFvl5ZvAz9
X-Proofpoint-ORIG-GUID: nqW0AaD4KfhoFm_6zMYsCWnFvl5ZvAz9
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0f50ad cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=2sccOLmyyyIGCYaHHw4A:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5MSBTYWx0ZWRfX/JmJuthUc5Nj
 x7voeZYN95NDRbVqfBWrfa4b2Q4aj9TMIxhLbRFStvVOglYG3Anbp0mes+870l0tiWRDs/aYUar
 BExnNSqbe44pHli575xbo/T/Dn7+icQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010091

TRB_SEGMENT_SIZE is hardcoded to 4096 bytes, but on kernels built with
a larger PAGE_SIZE (e.g. 16K or 64K page arches) the IOMMU still maps
and unmaps in units of PAGE_SIZE. The driver maps the page containing
the ring segment, but reports the start of that page as the ring
address and PAGE_SIZE as its size. This is only correct if the segment
starts at offset 0 in its page.

For both the transfer rings and the event ring, add that offset to the
mapped iova before sending it to the ADSP over QMI, so the reported
address points at the start of the segment rather than the start of
its page. Also report the sg entry length (TRB_SEGMENT_SIZE) instead of
PAGE_SIZE as the ring size. The offset is taken from the sg entry
rather than from the ring's DMA address, because when xHCI is behind an
IOMMU that address is an IOVA, and its low bits need not match the
offset within the page.

With the offset added, IOVA_MASK() on the reported iova no longer gives
the page-aligned iova that was mapped. Have uaudio_endpoint_setup() pass
back the mapped iova, and use it for the cached data/sync_xfer_ring_va
and the drop_sync_ep/drop_data_ep unmaps.

Fixes: 326bbc348298 ("ALSA: usb-audio: qcom: Introduce QC USB SND offloading support")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
---
 sound/usb/qcom/qc_audio_offload.c | 45 +++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 16 deletions(-)

diff --git a/sound/usb/qcom/qc_audio_offload.c b/sound/usb/qcom/qc_audio_offload.c
index 7e8bafd124b0..d3d32d9f8963 100644
--- a/sound/usb/qcom/qc_audio_offload.c
+++ b/sound/usb/qcom/qc_audio_offload.c
@@ -1177,6 +1177,7 @@ static int uaudio_transfer_buffer_setup(struct snd_usb_substream *subs,
  * @card_num: uadev index
  * @mem_info: QMI response info
  * @ep_desc: QMI ep desc response field
+ * @ring_iova: returns the iova the transfer ring page is mapped at
  *
  * Initialize the USB endpoint being used for a particular USB
  * stream.  Will request XHCI sec intr to reserve the EP for
@@ -1188,7 +1189,8 @@ static phys_addr_t
 uaudio_endpoint_setup(struct snd_usb_substream *subs,
 		      struct snd_usb_endpoint *endpoint, int card_num,
 		      struct mem_info_v01 *mem_info,
-		      struct usb_endpoint_descriptor_v01 *ep_desc)
+		      struct usb_endpoint_descriptor_v01 *ep_desc,
+		      unsigned long *ring_iova)
 {
 	struct usb_host_endpoint *ep;
 	phys_addr_t tr_pa = 0;
@@ -1196,6 +1198,8 @@ uaudio_endpoint_setup(struct snd_usb_substream *subs,
 	bool dma_coherent;
 	unsigned long iova;
 	struct page *pg;
+	unsigned int ring_size;
+	unsigned int ring_offset;
 	int ret = -ENODEV;
 
 	dma_coherent = dev_is_dma_coherent(subs->dev->bus->sysdev);
@@ -1220,6 +1224,8 @@ uaudio_endpoint_setup(struct snd_usb_substream *subs,
 	pg = sg_page(sgt->sgl);
 	tr_pa = page_to_phys(pg);
 	mem_info->dma = sg_dma_address(sgt->sgl);
+	ring_size = sgt->sgl->length;
+	ring_offset = sgt->sgl->offset;
 	sg_free_table(sgt);
 	kfree(sgt);
 
@@ -1231,8 +1237,11 @@ uaudio_endpoint_setup(struct snd_usb_substream *subs,
 		goto clear_pa;
 	}
 
-	mem_info->iova = PREPEND_SID_TO_IOVA(iova, uaudio_qdev->data->sid);
-	mem_info->size = PAGE_SIZE;
+	/* add intra-page offset so DSP IOVA resolves to the correct 4K slot */
+	mem_info->iova = PREPEND_SID_TO_IOVA(iova + ring_offset,
+					     uaudio_qdev->data->sid);
+	mem_info->size = ring_size;
+	*ring_iova = iova;
 
 	return 0;
 
@@ -1260,6 +1269,8 @@ static int uaudio_event_ring_setup(struct snd_usb_substream *subs,
 	bool dma_coherent;
 	unsigned long iova;
 	struct page *pg;
+	unsigned int ring_size;
+	unsigned int ring_offset;
 	int ret;
 
 	dma_coherent = dev_is_dma_coherent(subs->dev->bus->sysdev);
@@ -1288,6 +1299,8 @@ static int uaudio_event_ring_setup(struct snd_usb_substream *subs,
 	pg = sg_page(sgt->sgl);
 	er_pa = page_to_phys(pg);
 	mem_info->dma = sg_dma_address(sgt->sgl);
+	ring_size = sgt->sgl->length;
+	ring_offset = sgt->sgl->offset;
 	sg_free_table(sgt);
 	kfree(sgt);
 
@@ -1298,8 +1311,10 @@ static int uaudio_event_ring_setup(struct snd_usb_substream *subs,
 		goto clear_pa;
 	}
 
-	mem_info->iova = PREPEND_SID_TO_IOVA(iova, uaudio_qdev->data->sid);
-	mem_info->size = PAGE_SIZE;
+	/* add intra-page offset so DSP IOVA resolves to the correct 4K slot */
+	mem_info->iova = PREPEND_SID_TO_IOVA(iova + ring_offset,
+					     uaudio_qdev->data->sid);
+	mem_info->size = ring_size;
 
 	return 0;
 
@@ -1435,6 +1450,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 				struct qmi_uaudio_stream_resp_msg_v01 *resp,
 				int info_idx)
 {
+	unsigned long data_ring_iova = 0, sync_ring_iova = 0;
 	struct q6usb_offload *data;
 	int pcm_dev_num;
 	int card_num;
@@ -1467,7 +1483,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	resp->std_as_opr_intf_desc_valid = 1;
 	ret = uaudio_endpoint_setup(subs, subs->data_endpoint, card_num,
 				    &resp->xhci_mem_info.tr_data,
-				    &resp->std_as_data_ep_desc);
+				    &resp->std_as_data_ep_desc, &data_ring_iova);
 	if (ret < 0)
 		return ret;
 
@@ -1476,7 +1492,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	if (subs->sync_endpoint) {
 		ret = uaudio_endpoint_setup(subs, subs->sync_endpoint, card_num,
 					    &resp->xhci_mem_info.tr_sync,
-					    &resp->std_as_sync_ep_desc);
+					    &resp->std_as_sync_ep_desc, &sync_ring_iova);
 		if (ret < 0)
 			goto drop_data_ep;
 
@@ -1537,11 +1553,9 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	uadev[card_num].usb_core_id = resp->controller_num;
 
 	/* cache intf specific info to use it for unmap and free xfer buf */
-	uadev[card_num].info[info_idx].data_xfer_ring_va =
-					IOVA_MASK(resp->xhci_mem_info.tr_data.iova);
+	uadev[card_num].info[info_idx].data_xfer_ring_va = data_ring_iova;
 	uadev[card_num].info[info_idx].data_xfer_ring_size = PAGE_SIZE;
-	uadev[card_num].info[info_idx].sync_xfer_ring_va =
-					IOVA_MASK(resp->xhci_mem_info.tr_sync.iova);
+	uadev[card_num].info[info_idx].sync_xfer_ring_va = sync_ring_iova;
 	uadev[card_num].info[info_idx].sync_xfer_ring_size = PAGE_SIZE;
 	uadev[card_num].info[info_idx].xfer_buf_iova =
 					IOVA_MASK(resp->xhci_mem_info.xfer_buff.iova);
@@ -1575,13 +1589,12 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	usb_offload_put(subs->dev);
 drop_sync_ep:
 	if (subs->sync_endpoint) {
-		uaudio_iommu_unmap(MEM_XFER_RING,
-				   IOVA_MASK(resp->xhci_mem_info.tr_sync.iova),
-				   PAGE_SIZE, PAGE_SIZE);
+		uaudio_iommu_unmap(MEM_XFER_RING, sync_ring_iova, PAGE_SIZE,
+				   PAGE_SIZE);
 	}
 drop_data_ep:
-	uaudio_iommu_unmap(MEM_XFER_RING, IOVA_MASK(resp->xhci_mem_info.tr_data.iova),
-			   PAGE_SIZE, PAGE_SIZE);
+	uaudio_iommu_unmap(MEM_XFER_RING, data_ring_iova, PAGE_SIZE,
+			   PAGE_SIZE);
 
 	return ret;
 }

-- 
2.43.0

