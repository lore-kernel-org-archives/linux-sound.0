Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162945;
	b=fPFTIdLRfO05tmSclSROUfOwVfMCmG+Ks3zZy3/IRGRSEzi+ZKR8KTLOnGsqGCioR0pV
	 4RBgl7JtcLLxwlUfEbLDuVqh64/sApXc8RXg+aH4tk66WX6jh5TYABC0BMb3FirKamZoB
	 4+IhYUQxldybO71C5A4e4CGjrZTSeWwH1eN9nd2wfzsC4Fsu8YCy1aU7dwWMZK3oA2SoV
	 DI3iEIENFxQ14M2dQq6aKFqUXuKMDxNd0aC7nkjy6r4qFXwVdaKprgB/TGkkPtNYGVgw/
	 ykAjSDR/xwzWIxUdour2ExGqgH4l+9R50iReVt/b034SEt94dwcDgxv+eL7rO4mJ9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nr9DPu5m1Vwa6sYVw/gNcFA6LSo3OkUpvMEf3AfWsN0=;
	b=sApuU2siU0ouURDzc59MHJGiTTQeCTXFXAWgH3Xy3xzBKvc1rZLJ7MtJX9Z5p9Fg9/RG
	 U3QdxuVMcZTVNTi4uIuCIUuXW3RtMT86fBSAuZwNDnwuh1QiEeSwYKGQBKhXATQ74aHXK
	 EcIch5Amus28LclM8F7f4DJpRr9FWVthMcxo1Vs3e5nE/0uvozwfcy0PnXcRKyzsIWxOP
	 Udh+5mzjCevv4qnCCCrEcRA9K/w+y5sjM2qCIt/+v+e1oPlPW1//wuCiarbCvg3JdO6wN
	 dxaBpgTjTs08OynKek2zTzYXEyT/5gdu3CBlbEihNfH2++pgxbky911X00dRRelAJeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XZnEHuCL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="irj7ngE/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8D8606A323
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 22:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8D8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XZnEHuCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irj7ngE/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J17e1627714
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 22:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nr9DPu5m1Vwa6sYVw/gNcF
	A6LSo3OkUpvMEf3AfWsN0=; b=XZnEHuCLPB8WOUs0VHg8zsPvvFGPQPpk4eTb5+
	/6FqpHLnEGYqltBU/nQXmoWmq+1vZS5DIeJeOEqlqijrBjaXkU76ZXTE4qzriIp+
	BYDOQ4aZN8K7I7Xob1lns0Ps2oqZaSVHk8MiJuGT93EgJCThMQcnrYi+R/fNFk3l
	7iYHVXt06LPCFCC4X1U2ciKh7j5uPGjV9NXWUbILAYG2PgzSfOzxB0l6nIYnqhWR
	Bs/8i5hnor6PLqT3MWXTBYQdqq+OoWBDj67w6XLC37iePgC2osjUan+5HGyJc0QR
	fi23HejyaD8UQlFsHvpOM4/MmZ7nC5vqymoqeEsQhVB0JTqw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7are3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 22:09:03 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so7965774eec.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796162943; x=1796767743; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nr9DPu5m1Vwa6sYVw/gNcFA6LSo3OkUpvMEf3AfWsN0=;
        b=irj7ngE/xsLPCMJVuP7OixsT8j0L82Hi9rNsQc3qvJcmR5EpHanMGG3weqrR9fL7l0
         tbw6U9qONP5vXtQnWAJLYTq+piBeeHFv8D4MgwP/oFy7CvpZsWumrkjdKAXHxldB3tUh
         ActqKBIC9g/vPdkydFdKmF/Y9G4Djh/UGc6rkku4mA2Zt/MowjvrSmAxT/NGko0YqluI
         pL1dxwORNlXGmDeHjMasSMTCcynDgRJ1AK0dvPiKQU5hVDv/gKiBNFEK0ylIAKQcg0Ej
         gdNTZIHiHyL4UKs5tKh2bCY5sfZ0jieWOp0HdxTMVHQtLAp6v0TKfx/bkJaYxtrlHsov
         874A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162943; x=1796767743;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nr9DPu5m1Vwa6sYVw/gNcFA6LSo3OkUpvMEf3AfWsN0=;
        b=S9cTvZxJQlpjcvl7IeKjk5PyfHEsjYtyIgMTproLjSL4t00Knx3qlDVHwVMRltXDhr
         2vnUehYW255uponduxZ0TVrkGn1gXCn+L89u7faVaIOLfqF8z8Baf5mNgSbkIOucH36o
         rosFL2c5fVVESciGEYskR6tsHY/FKzyf6G8R4ikCbpF3WBmZigNSZrV/bjOKS+UiRmFt
         JdJZcNlcz3wU5kUFd2Fg/aIsWqjsz6Po5X6SxRiuwHzVlhCAm10i6TvGWCRDxZkhyq2m
         Ck8MZ5b6MwPTyUiEig/aqwXwvkonG5jLTyGrD2MnK9Q6+Zau6Vgokhv8DSZvlPxL/4cD
         Vmag==
X-Forwarded-Encrypted: i=1; AL+hErEptFyVPxGtmY85K5x2JVYrzsjAGytBJF0Qg/qUJthgvhh/IqHETzAoc1yWjbZ8Kb0UB7jNmiYzqiSdog==@vger.kernel.org
X-Gm-Message-State: APuU4Z/osPYNQwZ+l3jUD4i2nYnO9hlc62rd24367zKjN9UJXIf4TID+
	RONbhGnyRftAjKmQotgioSszvISILuYK0JUW+FAUZ3/cjtit2lr7tlDcftB2SIQYIfqLZUnfnXm
	iIzck5RtcjIBbiqAx10CXPLFnifg2cw1A/gH1HG8yD3c9P/DzCCDRbBbNm3cnZlM+dg==
X-Gm-Gg: AZFdTZfSrLbSHtw2hg+ICQK8vEyAOhJRTL9E1tccTxR4u2lULxJhlz10lC/XtxpC12J
	ENcaBA8eSx4khjYiWn57/mWD0O3IINack/HuELDocp48a3QSmY4K90Y62XhnxzNyEM5qHlUn5hg
	1GqIxhxeTF+Ta+U62X1K3fXG0VZ/b1ZdO3C+98sCJz2f33X0/4DTf0szU0/8jRDQaxeq4HZfxyL
	6kMjRC0FhkgaarXyAUBXv0x1oRqLYJDBSj6cCrcBmlssjYVxgQj5fq2/fc2pjrAecmlWx7Sj8St
	4JfWQAJx2pKG4y/M63ScWkcrVux2ijO0YsBTQ2P4Rmr//Ree/IlzjDKQ6ffJq4oQngy15ozP3XN
	8NzfBx0qqxKgyEWVwMEFhJzg9Tx4pLixm2N9YkChG6ajFbIZjmlIp0meJSq3FosZXg0lc2ojX3m
	K1Eg4Jy5V7gIBxXK7BVXxzRcnA
X-Received: by 2002:a05:7301:d804:b0:386:b076:a940 with SMTP id 5a478bee46e88-386b076a9e4mr28750658eec.26.1796162942739;
        Tue, 01 Dec 2026 14:09:02 -0800 (PST)
X-Received: by 2002:a05:7301:d804:b0:386:b076:a940 with SMTP id 5a478bee46e88-386b076a9e4mr28750631eec.26.1796162942176;
        Tue, 01 Dec 2026 14:09:02 -0800 (PST)
Received: from hu-wcheng-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm38279881eec.27.2026.12.01.14.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:09:01 -0800 (PST)
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
Subject: [PATCH v7 0/4] Add larger page size support for USB audio offload
 path
Date: Tue, 01 Dec 2026 14:08:59 -0800
Message-Id: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAHtFD2sC/33QwU7DMAwG4FeZcqZTnDhOshPvgVCVpCkrbAs0W
 wWa+u6kQ4IdUi6Wfsn+bPnKchyHmNluc2VjnIY8pFMJ+mHDwt6dXmIzdCUzwQVxI7ABemtT3x+
 S69oJWo+N7ACJI1daIytz72Psh8+b+fT8k/PFv8ZwXqClYz/kcxq/bksnWPr+8ydoeIPWkY/Eg
 5P8MeW8/bi4Q0jH47YUtqyZxD1kapAokHFIkmz03tMKJP8gy2UNkgUCqawwXRDIzQqE95CtQVi
 gXqAzRKCV1SuQ+oUA6hepApEGgyAoWggrEN1D1Yto+ZEygSKPnOuuAs3z/A3gVE4tOAIAAA==
To: Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Mathias Nyman <mathias.nyman@linux.intel.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX/8SuJD7FcVx7
 WebtW5bcs1NisVd/Mw8mWyn1JJRn0wnUspIMmm4QeKw8W79tf4e5bFckvbPaEQbzzYAzzbzE1XA
 xKoJV0jKvqghyP7u9vIKKH+QzBCjGRR1PbAUX5/ch8zYiCuiPMhMApTVpOjT16JnZ2TyHv2yTEu
 u2ZIraGJwAWKA1OEljsLdK9KAwGEI33kwKWPCdonb6xCyDBeT9bHVyya8IQYX4iHqkVyTzFrj7w
 ADTWKq6lgMDFZCKkHB+jE3aSPXcJNipVKn/25XgeYItIZKXZ+boCOQx6Gou7782tdLTFh7W3vZ8
 lojaN88Ltbqs30uBwrsqnIURomogBjPi+DsVG3ypAEJ/SW20fHF3uQ9FJWGTD3qRo+MCEYrx4X4
 AsI7abJERBn6zxVsYaM8Qq/G+W1EzM3ti0zsorNDU+UB4Pqwe+rpwPlsziekjL714hWBgxDrIt6
 LHDdQ8Dhkc4Y8HW686g==
X-Proofpoint-ORIG-GUID: tQGNRrRdtHz_9pHDmqKJJPrgPNwX56KB
X-Proofpoint-GUID: tQGNRrRdtHz_9pHDmqKJJPrgPNwX56KB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX7fTILLINZHkq
 Ym7QkKXNLtyyekbBhryIgFofWZvhj5cAyqZAKhq0BVKf7W5uI8mmfLh5FHvETBncHihaCOWN/yr
 /I8xyZPx77Y52DMzXaHEYIFyou3F0j8=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f457f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=QyXUC8HyAAAA:8
 a=ag1SF4gXAAAA:8 a=iox4zFpeAAAA:8 a=p1Is3fgI91k69P5NFCwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010088

On some environments, 16kB pages can be enabled from the Linux subsystem,
which manages the IOMMU mappings for the audio DSP within the system.  In
the current design, the following assumptions break when 16k pages are
utilized:
  1. xHCI ring size is equal to PAGE_SIZE
  2. Ring addresses start at the beginning of a page

When the USB offload driver maps the rings (w/ the audio DSP SID), it is
set with a 16k granular, which is a problem, as several xHCI rings could
exist on the same page.  This is because the rings are currently allocated
from the segment_pool.  Hence, potentially mapping non USB audio related
rings into the region accessible by the audio DSP.

To mitigate this, sideband rings are no longer allocated from the
segment_pool.  When PAGE_SIZE is larger than TRB_SEGMENT_SIZE, xHCI
allocates the segments of sideband-tagged endpoint rings, and of the
sideband secondary event ring, using dma_alloc_coherent(), which gives
each segment a page of its own.  Before the USB audio offload path is
enabled, the USB audio data streams/endpoint are not active.  Only when
the class driver issues a usb_set_interface() call (done from
snd_usb_endpoint_prepare()), will the xHCI allocate the transfer ring
resources.  The offload client driver therefore tags the endpoints with
xhci_sideband_add_endpoint() before that point.  The new ring allocation
flow for sideband/offload clients will be as follows:

handle_uaudio_stream_req()
  ▼
enable_audio_stream(subs, ..., pcm_card_num)
  ├─ data_ep = uaudio_find_host_endpoint(subs, subs->data_endpoint)
  ├─ xhci_sideband_add_endpoint(sb, data_ep) ← ep->sideband = sb; ep->no_pool_alloc = PAGE_SIZE > TRB_SEGMENT_SIZE
  ├─ snd_usb_endpoint_prepare(chip, sync_endpoint) ─┐
  ├─ snd_usb_endpoint_prepare(chip, data_endpoint)  ├─→ xhci_add_endpoint()
  │                                                 ▼
  │            xhci_endpoint_init(xhci, virt_dev, ep, ...)
  │            new_ring = __xhci_ring_alloc(..., ep->no_pool_alloc, ...)
  │            ▼
  │            xhci_alloc_segments_for_ring(xhci, ring, flags)
  │            ▼
  │            xhci_segment_alloc(xhci, max_packet, num, ring->no_pool_alloc, flags)
  │            seg->trbs = dma_alloc_coherent(dev, TRB_SEGMENT_SIZE, &dma, flags)
  ▼
xhci_sideband_get_endpoint_buffer(sb, data_ep) → xhci_ring_to_sgtable()

Similar logic is added for the secondary interrupter path as well.  The USB
offload class driver calls xhci_sideband_create_interrupter(), which will
be responsible for allocating the secondary event ring.

xHCI core remains responsible for freeing these rings, once the endpoint
has been dropped or the slot disabled.  This also covers disconnecting the
USB audio device while audio offload is active: usb_set_interface()
returns early as the interface is unregistering, and the rings are freed
later, when USB core drops the device's endpoints.  As xhci_free_dev()
frees the virt device with interrupts disabled, where dma_free_coherent()
can't be called, those rings are freed after xhci->lock is released.

This was confirmed to work on the SM8350 MTP platform, with the
CONFIG_ARM64_16K_PAGES config enabled, alongside tinyaudio binaries:

tinymix -D 0 set 513 1  (Enables USB_RX multimedia#1 path)
tinyplay -D 0 -d 0....  (Routes PCM data to ASoC platform sound card)

Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
---
Changes in v7:
- Rebased to Mathias' for-usb-linus branch
- Added some fixes tag as suggested by sashiko
- Link to v6: https://lore.kernel.org/r/20261109-16k_offload_v1_b4-v6-0-858c6e0e007d@oss.qualcomm.com

Changes in v6:
- Reordered patches so that offload works in between changes.
  Specifically patch#3 added a change in xHCI sideband to require
  the sideband ep add to happen before ring is assigned.
- Fixed sashiko bot warning about the cleanup path in qc_audio_offload
  during error cases.
- Link to v5: https://lore.kernel.org/r/20261103-16k_offload_v1_b4-v5-0-67184126e91c@oss.qualcomm.com

Changes in v5:
- Dropped the offload client owned segment pool, as suggested by Mathias.
  xHCI now allocates sideband ring segments with dma_alloc_coherent() when
  PAGE_SIZE is larger than TRB_SEGMENT_SIZE.
- Free rings that are not allocated from the segment pool outside of
  xhci->lock in xhci_free_dev().
- Modified the xhci_ring_to_sgtable sequence to address an error from Sashiko
  where it questioned the safeness of virt_to_page.  Leverage
  dma_get_sgtable, which will call the appropriate DMA mapping
  implementation.
- Link to v4: https://patch.msgid.link/20260909-16k_offload_v1_b4-v4-0-f24a86617597@oss.qualcomm.com

Changes in v4:
- Split xHCI patches from xHCI core and xHCI sideband.
- Make the dedicated offload segment pool optional for secondary
  interrupter creation. (xfer rings support this already in previous
  revs)
- Fixed some inter-patch build/functionality failures in
  qc_audio_offload. Incremental builds between patches now
  work on 4k pages. (16k support at end)
- Link to v3: https://patch.msgid.link/20260903-16k_offload_v1_b4-v3-0-135928dc2408@oss.qualcomm.com

Changes in v3:
- Moved sideband segment pool assignment to when a sideband endpoint
  is added.
- Address an issue where during USB device disconnect (while offload
  active), where the offload client driver is freeing the DMA pool
  before xHCI core is able to free the dma allocations.
- Update xhci_ring_to_sgtable to correctly allocate and fill the sg
  table which capture rings within page offsets.
- Link to v2: https://patch.msgid.link/20260828-16k_offload_v1_b4-v2-0-8a46369ebbb6@oss.qualcomm.com

Changes in v2:
- Moved from using alignment_req to having the offload driver maintain
  its own segment pool.
- Fixed OOB condition seen in xhci_ring_to_sgtable() and will capture
  page offsets properly.
- Addressed inter-patch build failures.
- Link to v1: https://patch.msgid.link/20260824-16k_offload_v1_b4-v1-0-49a6be60ca30@oss.qualcomm.com

To: Mathias Nyman <mathias.nyman@intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
Cc: linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-sound@vger.kernel.org

---
Wesley Cheng (4):
      usb: xhci: sideband: fix ring sg table for sub-page TRB segments
      usb: xhci: Allocate sideband ring segments with dma_alloc_coherent()
      ALSA: usb-audio: qcom: tag sideband endpoints before ring allocation
      ALSA: usb-audio: qcom: fix xfer ring IOMMU unmap on 16K+ page kernels

 b-audio: qcom: Free QMI handle    | 258 ++++++++++++++++++++++++++++++++++++++
 drivers/usb/host/xhci-mem.c       |  63 +++++++---
 drivers/usb/host/xhci-sideband.c  |  93 ++++++++------
 drivers/usb/host/xhci.c           |  13 ++
 drivers/usb/host/xhci.h           |   5 +-
 sound/usb/qcom/qc_audio_offload.c | 203 +++++++++++++++++++++---------
 6 files changed, 524 insertions(+), 111 deletions(-)
---
base-commit: 7599c0ca3e9e2b3676e83b17ab33f73dfae12ea6
change-id: 20260824-16k_offload_v1_b4-3d1460405774

Best regards,
-- 
Wesley Cheng <wesley.cheng@oss.qualcomm.com>

