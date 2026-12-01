Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165803;
	b=yvLeoqrwGtC7dDwdNFduuC0xfpMnyExgJiAadAX72pufaU89IH6vasj0/vJGbTn6ybx5
	 dzinxqUMVR24u11NStbg+aQqDBoogwErgZ2/yPlWNUcctyvLn3M9Iqf08IZtf/DZPF+vc
	 aCx/S+Lxb9OH1z7SUwsVJB+O67WczNa3yH8Ht1opkHenH09cY1hEmnJRBl8xHYEt/9OtZ
	 X70E3wQ3Tld1A/jmFVn5nTnWrdGhvJ/8+sqOVnD+tFHl0Oqw20UxDBb2QNVPoQkeD6dwl
	 dHu6xr4DtKJXgwxdDSVKyzp9Q0unTUPZwESK1uXjRRzXSa3US7eaTQttDRkwmwvOPbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QcwALCxqvgwPhwGEA5FjRcfFz3+1AvOq3hEdMgc5gP8=;
	b=N4hJ3I95mS/vStij34BUIl7b7Y9YRCCsxm/qxVYLXXd0YErJxoOX46qKxmwc51Wp0ZUJ
	 lqOJi4x+O33D2zYF7JsITMBr/e8KorPtFzvNNjtY+jXrV6iLJi92uogzUoNw8dP5DP/t9
	 kNia57TVLQvD8hur7kbswh3r8Xn7ScXpHfyg0nzu1LeZNPRlF/NTnhfDJg7tsnH4Ds60v
	 n2IFEKS6YwqNG5G6wCEs2eObn1wq1LxudFL9fmJd0MV90Qs6rAY77S16ebfarUuyWMAVu
	 g69YrEIt35bQsbIqRuAdkiWhFm6RfabEd387Y/SgPSHiVwyqe51bp5hg9HZJXTroEjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l13BTtgv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+UfKEug;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA00606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 22:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA00606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l13BTtgv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+UfKEug
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Jel1h3566395
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 22:56:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QcwALCxqvgwPhwGEA5FjRc
	fFz3+1AvOq3hEdMgc5gP8=; b=l13BTtgv/B3XR1Yz+VlaH3vBr6PL2NhDTxdsEp
	f819giNX2aFgKEiZryg2gmkRciF9T0MRV+j6A14yHr4jbffMVgNdxw/6On6MqUJw
	wVWti4C5vWg+5K8TdNVxt8trquVYY+9vjn3XR4RlTiDBvNLzLEeqapHayGomENeF
	6NDlSWW/MN3Foijh9r7rlTDobfMj7/83v2/t/VokSIxraLhxrlWSv5TZiKA9CyrR
	HHlcPZA88fhUMTGpUknZYbRritkNryrUwTDReYf6YgOfbHRLdECHPeGZB/dtpIb+
	L4NW+iFeZBsEYh1l9PaxbdpdiVC1E91xQfT3E5qn9u+Em8dA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4ky8kfa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 22:56:42 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b588e4bd7fso8065789c88.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796165801; x=1796770601; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QcwALCxqvgwPhwGEA5FjRcfFz3+1AvOq3hEdMgc5gP8=;
        b=f+UfKEugwAOPYsXxB48LXeDPYXsaDUrPM3L5BjfWaGHgi87uv3QPjVRZ+A1htDbJ33
         2Lz2AFH++wKUR3iRllbbENMqL7DsUGoZNSzNSkYB1Kply6v3n94QFQ8dZZN7Vw71BrRR
         StycmWN4YOOpUnNP+pJqBnUPT+xXveb9Rk8yj4vEE/Wwu+X64Aoxg24UWpqHyIeSLVf2
         tOOxJYh7Rvc22ESl+xLSEioT9nYCcziwXKlr4nN+QQgE314og84J2pEHGkP1kdtVgVpc
         ZebRRqe1tSk7dzLNdK7NzjqkLiiUgwdBBpvn2ZTD49pT03OO7YTWpHGD29SnIi+SyKyE
         3Z/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165801; x=1796770601;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QcwALCxqvgwPhwGEA5FjRcfFz3+1AvOq3hEdMgc5gP8=;
        b=YWGXcTgo4xuOo/VGLYFqgM3L7/9QGwvIfzE+bswUuqWxQH0TqDGv5QvgraZ0QgdZwE
         N+ZSlOiJgGYA6yOy3T7VtZo+VvDWu141414x18mR6k/op/NFmjcNMA92PCu3FgoA5GO3
         +wRAthhGlSBrv9B1HsAcm4lnxGPuHRIpPbdmehkspm20EfyuUF54coAnyNkkzZuU4FLi
         A/ppFXWeNHyWmZ6NduttHQ83gHgYGoPvkA+tsa2kLvoX2ikkbitxdWzFLVQFmoVOnJNX
         y88PNztJvj19FsM5cAaExtGjtE+sXgZWT6fUX4lA0Osxgulnr7wXDqRNtS0rpLFdEXgS
         TRTg==
X-Forwarded-Encrypted: i=1; AL+hErERf1nd047r0zvdO4/BGe7o5LUgK9swkcE+jGbbznY4h08aa4TXNiaO/jEiyOAdojoqdc8dboKJ3Zbhng==@vger.kernel.org
X-Gm-Message-State: APuU4Z+0lw4Hpb/lvqz47Zh25hOfiERfEaQgFZ9NsoTTURp+7PMDC4hG
	OlRbHZgZvitqD9B0WwcWS9KglNlUnXwEywGco9CADn6uMTon/U8JpRDaE2pvsWQuKJ4tfCI+S/D
	A7DQmXzjAA7ZCPAoXmwGDeTFKexDmpcjzEa3m8pqQ6SzT0d0r2LaYT2AxxaCDjzbVkw==
X-Gm-Gg: AZFdTZdiB/CdimVTyg/2pRDVqy6Qn/yWiI3MdOfR4YfKfZ2Z7JlFMxeNwexhbGQMKZQ
	map2Uc7tc0V770LmYQVo2wzFlAr9nMnMV88xUy6PKwSpNVn4Jvd8fi0B5mvBDIcDuxlhNKrblz7
	N6iKl0WCGae91WfFMU728DW1GOYVNm3Iqxu9IjLnue+QqSzjgP41j2HY975fuzMX3W9z+z1+qh2
	ZDD/JIf3IgfcOMi5WQPyen0gE2+Yv9xAi4zvFATTD0hJrGu21rLhp+0zUbtsgA22NoY8iB07CCw
	1OJdcFdeicT1G1nDbJHGtUEt+SLgDyAxRWjVTRo7h8yBKEHbkltr0zqYv/iA5ohmteC59Dei3Mj
	wI5krmTv8gEgK302sA2tZ+mfDupGsZnEPRurTYxQaEfRJzkLAhOSB/SUYyrn11qwEyKoLqS0mwO
	wJ8JW3K/v6/6AlCfTGm8EdafVssg==
X-Received: by 2002:a05:701a:8148:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b55689eac0mr36215180c88.11.1796165801192;
        Tue, 01 Dec 2026 14:56:41 -0800 (PST)
X-Received: by 2002:a05:701a:8148:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b55689eac0mr36215153c88.11.1796165800623;
        Tue, 01 Dec 2026 14:56:40 -0800 (PST)
Received: from hu-wcheng-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm85585069c88.3.2026.12.01.14.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:56:40 -0800 (PST)
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
Subject: [PATCH v8 0/4] Add larger page size support for USB audio offload
 path
Date: Tue, 01 Dec 2026 14:56:35 -0800
Message-Id: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKNQD2sC/33QzU7DMAwH8FeZcqaTnQ8n4cR7IFSlScoK2wLNV
 oGmvjvpkNgOKRdLf8n+2fKF5TgOMbPHzYWNcRrykI4lmIcN8zt3fI3NEEpmHDiB4bJBem9T3++
 TC+2EbScbEVASSFBaS1bmPsbYD19X8/nlN+dz9xb9aYGWjt2QT2n8vi6dcOn7z5+wgUZaR10k8
 E7AU8p5+3l2e58Oh20pbFkz8XvI1CBeIOMkCbKx6zpagcQNsiBqkCgQCmW5CZ5LMCuQvIdsDZI
 F6rl0hgi1snoFUn8QYv0iVSDSaCRyihb9CkT3UPUiWn6kjKcIEUCHFUjfIA5Yg3SBXLAhuMCVg
 Bo0z/MPGrD2D4ECAAA=
To: Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Mathias Nyman <mathias.nyman@linux.intel.com>
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0f50aa cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=QyXUC8HyAAAA:8
 a=ag1SF4gXAAAA:8 a=iox4zFpeAAAA:8 a=p1Is3fgI91k69P5NFCwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5MSBTYWx0ZWRfX70JAiwuBSyjZ
 qfvSJ6K9Jn+UuW3FU2fKoD6sGt5H3Aqsq99iMloHOOas5FH+ge4EL594h4OU3eBFyLRXLDT2eqm
 jX4pXJB5tZZvIRfXFWhtyPjA5uryCss=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5MSBTYWx0ZWRfX2H4Qu+AsqArt
 t2BZA1rK6aBwcH+OjoxHn9ezVHR+gDl3masEWtDnmlfRdlRX6n9nEWTzH3Be0nWKDlOM2RjHXnN
 sgqlMWxR2O2q/B7mh2UO6+NScRvb8gxixLS4kekwHycvbCoG5f2bjzFPlNgleEow9y+XYMT5XD9
 Ew5JHlCoIEJ7orntQgwTiTEAk0p++BAAEyhoIPk9XifjHpKbY0CteHKE55jYUXDGo6WzTys4c9B
 P69oBRVoIziOUZzb/ZcLGa0kP72UvTPDUDoWb9ptQiQGW9EdQ4We5k5QX33GcDW1Vx6gTnyTmMn
 oqM0z4emXFf0E5vD8uruIRMFc2CiShKEvZK+YN5/CjQ0VXCQp86/ZpOnSLTZoqMpvbVVvypNs4L
 1bEI/XjG7Enp8vXPJs5INswYkh3j9ezgQIke+LzS1IpoAVSstM+jRS1EPjJtKU8BdcXN+TtWs7j
 fPHd3CnchET45Tsfk2g==
X-Proofpoint-ORIG-GUID: ytyx8-Pitq8qpETQ3Dr__OEh7KdalscD
X-Proofpoint-GUID: ytyx8-Pitq8qpETQ3Dr__OEh7KdalscD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010091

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
Changes in v8:
- Fixed random file inclusion in patchset#2.
- Link to v7: https://lore.kernel.org/r/20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com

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

 drivers/usb/host/xhci-mem.c       |  63 +++++++++---
 drivers/usb/host/xhci-sideband.c  |  93 ++++++++++-------
 drivers/usb/host/xhci.c           |  13 +++
 drivers/usb/host/xhci.h           |   5 +-
 sound/usb/qcom/qc_audio_offload.c | 203 +++++++++++++++++++++++++++-----------
 5 files changed, 266 insertions(+), 111 deletions(-)
---
base-commit: 7599c0ca3e9e2b3676e83b17ab33f73dfae12ea6
change-id: 20260824-16k_offload_v1_b4-3d1460405774

Best regards,
-- 
Wesley Cheng <wesley.cheng@oss.qualcomm.com>

