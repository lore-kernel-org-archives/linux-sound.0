Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165854;
	b=pLwiOuTdMLHs8Z9bpS3iVeK5TkEaK7WS+7AmvDBdrMtkYeIJESOm1l00roYg5O9atyj0
	 jPsKjC9iTeYSQwwFC+NBTJGBhrVPkl0v8fP33kCXkRtOCQ5vpkb4HR/q1MMvDlwmACO6g
	 Ea5gqmlso3T+xZJumv3mT5rVHMahJRwTTdnSkiNERIGSIBIoMaOdJ+WkdUPHC2P1XuskX
	 c6cayCXKI6T7bvXM2RMz4mKbFw3Xv151FeJIwayd8u5tiuPAp4bHzdV/uVlChmVmz8H9Y
	 9XthgqdZ27NEK6+3KnCSP/e1gF6Y5JVDthG5S4VzZ1uJMF/BQ4pMTKRyj5OtV8YzlJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=renevH9HUvlR+sYdaAqKFAaZOlHpCzbmy1JnvcM/s3I=;
	b=hczq4m0ZcSGaA3cmGi7T3VtPdHe9WkA3PxIRxbyy8awndQ0Yta6yj9SiWDpVeA+CK/Ey
	 QPUgJYUeehIWrVZQaGt/ztqsi0netYN7p+Dh+syEcHEG8Itddp4lNLeS7T9QPIlIjRtI/
	 mBl/DwIsUr1i5zZPVYS+TkrnHO5ajUTtOlrtgEa2S3hT5nPcaQjlHqLsIbZ4iaSN+Dvl6
	 jqcPzHHKQbcbO9gZabSlC4SLhxzCbzZ+HviR2x2qKH8kkUtHPjFcyqfZDVJ2Z0784lRgu
	 brfhn6GXDyMfzsodj/VzrGinJnvOpT2dhlz3fbrZ2XApNRzl0YQAi+fiEpnm3TLLzgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZxsX+op9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfMAPA2P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290AC606A32A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 22:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290AC606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZxsX+op9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfMAPA2P
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JcqVg2196310
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 22:57:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	renevH9HUvlR+sYdaAqKFAaZOlHpCzbmy1JnvcM/s3I=; b=ZxsX+op9D5x6WCjE
	b02DrjiY8zLar4x24ypuzYRSTC/3i/jiL6jwMHM076UMZzCdX2Iha87InwamZANS
	ZdqjsodyFNCMXznDe7dsK0g497V1kbeyKkYtv+DZVBZd7m/N9xdD09LcdK4esKCV
	9lFLYP0upSS1ee2/FO/+2dbCqZZaKXd6Cevv18Yse7bKkEODMG08Oy9yYYI9WZRQ
	I+AFLk8BjuRJQuFDi/cqxBdSqEsfy7DC2IHct1hG/+fiAzGqF3zqN+8dVwC1O2qZ
	D2mkm0k4YeFcU+JzW9KyY4wRtSNatTUtBr4IHJRj+OEQ3RQXOS1/kU9yuBfh62zy
	fM8Vhw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k18ksu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 22:57:33 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so367873eec.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796165852; x=1796770652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=renevH9HUvlR+sYdaAqKFAaZOlHpCzbmy1JnvcM/s3I=;
        b=YfMAPA2Pn9TMjbHtUR87Ulwd27XsVMcjGx0p7E3RmYtF+PEmhOXFaWjab2z859ni6M
         nFLhqfE8KXWT+a2zSr68pxIC1J/bsAM15JQ4Kdvw9mGhMzYxLfeYNagJWoTJ5O1msy6L
         N8j9P1Z32Ewe6VIlGa1OF+HBDwKWc7RM9mm+W7zes86W0QRS2AMSWj6UIqmPvzylbzu3
         uQEeTQCKJJ7PehKsC3O2aI3YsejhLa/GlIwHkwe+NLULnVhh1QaMpqa+8BVwU84HtMVz
         j2hu69hwRR7OlPifftqpMYXgSunD3MTXVjtIKrncKAfLdKjCDzNJZ65OdLJI5IZ5X3O+
         5jDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165852; x=1796770652;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=renevH9HUvlR+sYdaAqKFAaZOlHpCzbmy1JnvcM/s3I=;
        b=VZNVHQ1fQElqeKdrWgIbjOjKjyIBBUpmdIYTw8q2KeEvGfnoLhwD6aMMXXhVyr2/m0
         /Lr5O9W4Y14o38ON/eb0M+vf+sOnt6DPgVTeQ1kSF5aWD5Bkpe3DMgF+BiERlkJwDhoV
         PfxFyMlj2y8b6Lg4IcKYvb/f9b80e3+u/0tLW0CuJB0xJOFmsXh8ahB+EfrbFkL6Dgdr
         tLTbShxn30PGNVkl5/9U0XDQEuDrs3umwBNg6AH1U0i9EQXodfWthiK6zOx4RMona/0v
         CB03gfij3hs2mfj12LKvSQ0xktoLse4Rznro4R9XTSRBr9xnDTtjtP/F2zlFfyQ6g6CR
         qcvA==
X-Forwarded-Encrypted: i=1; AL+hErEki6RPc5sWnAUIb0ZQepV8vMWea42qH9SkV1eh6OBwY1VNHNyg7C9XCszSVL1lm0ai/d4ypgYOB4ELEA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8R+mZ0fLY8Y+XBkTyeL+kWpWxDukA099uy+mjv5VFUcrslAZx7
	sHdGGBv0/94Pliel3opovvOk3oOgtJre7IoAAHkC+kAbtBDwkGUbdEwtg2g3d50P26NZE+4lsEu
	+EySGUxNTM0QDrgXio2IofbgnbErza90zvpPImnmdUsa92A/romlNCnIxyHVrpOB3GA==
X-Gm-Gg: AZFdTZdjEV1swfqIM7hiBMI18PIaaBTyl2MgGuD29HamcjxYdsuG2pQFYT1gN9UhUUa
	6eptZHCwgCOMJnFqe/lK3Vs0hBkcVNMGS4wgDUwB1x9ANv6tH7lcykgPaPLkxXq4Ngwede3IXmH
	l6iE2XbWQAwyasve++6hqhZv6ea/lLIGw70UiS+nFbvhB9ZW+FJBa4XgmwvgrQUVBxCI+cHxY/g
	FzyQ+MWe8bHrFciQ0lR2CeSnhN/RAY71ptqFV3GAO1E4JnEenQujpZAQkJwlI1z+F4reY94Zd+r
	UpN1a2KCCoyVQdA/LVqyZD/iW/euysZLCjN7rMLUDSD1hgOZ+Vo+5yQeKjX0Hu1DQi60MMHDmye
	X+ud/Mg5I+praoy9dGXgEAQOe8i5rAvalmpktv7FIPE00+FwMSYGEGMfJMQJIHVsnuZykIJKW6G
	7GT2k0p+ftiVv8NluthiU=
X-Received: by 2002:a05:7301:18aa:b0:386:a0cc:b97d with SMTP id 5a478bee46e88-386a0ccbd2fmr32654363eec.4.1796165851944;
        Tue, 01 Dec 2026 14:57:31 -0800 (PST)
X-Received: by 2002:a05:7301:18aa:b0:386:a0cc:b97d with SMTP id 5a478bee46e88-386a0ccbd2fmr32654331eec.4.1796165851354;
        Tue, 01 Dec 2026 14:57:31 -0800 (PST)
Received: from [10.73.198.203] (pat_11.qualcomm.com. [192.35.156.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm74346295eec.0.2026.12.01.14.57.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 14:57:31 -0800 (PST)
Message-ID: <05c4ea5f-a67a-4d0a-a469-dcf4816c4dc4@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:57:30 -0800
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 0/4] Add larger page size support for USB audio offload
 path
To: Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org,
        Mathias Nyman <mathias.nyman@linux.intel.com>
References: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
Content-Language: en-US
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
In-Reply-To: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: _2vV9go5y7gI6Ri-C1QE87mxg1EHRpi4
X-Proofpoint-ORIG-GUID: _2vV9go5y7gI6Ri-C1QE87mxg1EHRpi4
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0f50dd cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZdW6uxA9NKXbfdqeeS2OGA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=mCSKKvACUr6GVw8vpA8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5MSBTYWx0ZWRfX/RGErfuoCJw5
 foONwwxsm7L+N2ETWbEaXGlSd2h/FjmUGuTFjgjT+SE3SMkjIHHWYQNkiSDgPXWvZHVMgycKyYh
 5s/F61gjB7f1Fs7RtUKC6wcZ3hs4MWXKdTmECxR7STbz70Xd6flfKIEewA6w/TW4o9bsP7qkHNi
 jz/wye61o1v3X86DfKtI9y4rDUu54CyTK/pwfnXhvEItD2PXQs0Hvyj8GaJcOoQaob2tLndy6lD
 aOj1y7GkzD8pQYUGz//3NBrQ31AbQuzEADAKMKQZkACs/cSYE+XbhuWyfJByK2zX9rQHJC7U6t8
 NCpB6VtqlH6W8CkfLcNVxbReh5v+aeGopjdEGNqMnc96XqDnB2K9kJVuPFwHkzlqtWtbWJMfwEN
 T6tHk2/OwHNYaoAu9mf1SoDcS67QU1QJt/0xOv5P8dqg41uiAVreakBXnLs6zDuRx5nnhMnMeUy
 XrTMmhZ3jdh73DMglfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5MSBTYWx0ZWRfX1EhAmfcODx7j
 g8Zb8ffObFcFyPf6wBNVacRBUvIYd2XLg4QVpSJSJ5JsZJJz9+vXJf3eMGWpH7GvQYcD/nRWEIA
 VIrdg1ac17osHwku2nTkRAScCgslAtA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010091



On 12/1/2026 2:08 PM, Wesley Cheng wrote:
> On some environments, 16kB pages can be enabled from the Linux subsystem,
> which manages the IOMMU mappings for the audio DSP within the system.  In
> the current design, the following assumptions break when 16k pages are
> utilized:
>    1. xHCI ring size is equal to PAGE_SIZE
>    2. Ring addresses start at the beginning of a page
> 
> When the USB offload driver maps the rings (w/ the audio DSP SID), it is
> set with a 16k granular, which is a problem, as several xHCI rings could
> exist on the same page.  This is because the rings are currently allocated
> from the segment_pool.  Hence, potentially mapping non USB audio related
> rings into the region accessible by the audio DSP.
> 
> To mitigate this, sideband rings are no longer allocated from the
> segment_pool.  When PAGE_SIZE is larger than TRB_SEGMENT_SIZE, xHCI
> allocates the segments of sideband-tagged endpoint rings, and of the
> sideband secondary event ring, using dma_alloc_coherent(), which gives
> each segment a page of its own.  Before the USB audio offload path is
> enabled, the USB audio data streams/endpoint are not active.  Only when
> the class driver issues a usb_set_interface() call (done from
> snd_usb_endpoint_prepare()), will the xHCI allocate the transfer ring
> resources.  The offload client driver therefore tags the endpoints with
> xhci_sideband_add_endpoint() before that point.  The new ring allocation
> flow for sideband/offload clients will be as follows:
> 
> handle_uaudio_stream_req()
>    ▼
> enable_audio_stream(subs, ..., pcm_card_num)
>    ├─ data_ep = uaudio_find_host_endpoint(subs, subs->data_endpoint)
>    ├─ xhci_sideband_add_endpoint(sb, data_ep) ← ep->sideband = sb; ep->no_pool_alloc = PAGE_SIZE > TRB_SEGMENT_SIZE
>    ├─ snd_usb_endpoint_prepare(chip, sync_endpoint) ─┐
>    ├─ snd_usb_endpoint_prepare(chip, data_endpoint)  ├─→ xhci_add_endpoint()
>    │                                                 ▼
>    │            xhci_endpoint_init(xhci, virt_dev, ep, ...)
>    │            new_ring = __xhci_ring_alloc(..., ep->no_pool_alloc, ...)
>    │            ▼
>    │            xhci_alloc_segments_for_ring(xhci, ring, flags)
>    │            ▼
>    │            xhci_segment_alloc(xhci, max_packet, num, ring->no_pool_alloc, flags)
>    │            seg->trbs = dma_alloc_coherent(dev, TRB_SEGMENT_SIZE, &dma, flags)
>    ▼
> xhci_sideband_get_endpoint_buffer(sb, data_ep) → xhci_ring_to_sgtable()
> 
> Similar logic is added for the secondary interrupter path as well.  The USB
> offload class driver calls xhci_sideband_create_interrupter(), which will
> be responsible for allocating the secondary event ring.
> 
> xHCI core remains responsible for freeing these rings, once the endpoint
> has been dropped or the slot disabled.  This also covers disconnecting the
> USB audio device while audio offload is active: usb_set_interface()
> returns early as the interface is unregistering, and the rings are freed
> later, when USB core drops the device's endpoints.  As xhci_free_dev()
> frees the virt device with interrupts disabled, where dma_free_coherent()
> can't be called, those rings are freed after xhci->lock is released.
> 
> This was confirmed to work on the SM8350 MTP platform, with the
> CONFIG_ARM64_16K_PAGES config enabled, alongside tinyaudio binaries:
> 
> tinymix -D 0 set 513 1  (Enables USB_RX multimedia#1 path)
> tinyplay -D 0 -d 0....  (Routes PCM data to ASoC platform sound card)
> 
> Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
> ---
> Changes in v7:

Sorry please ignore this version.  I had some artifacts in my workspace 
that carried over.  I apologize...  resent v8.

Thanks
Wesley Cheng


