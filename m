Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124315;
	b=3SBRYyAjZYw0PAN2UnNqTYQn2aV067pwPwwSXo5K2NikTSiLx/gvLgFH25yJlKZiIPzp
	 vbMTGtkV28B49wjRcPXk6GvYBdjbleCLeEEPLxErDq8doXj34OgxfkZ/Dplgx+MaI3ij+
	 yDaMSbIcn6sT6tQ3qJSB87ZgR8b8QGOtUZqBEu8ow7rxAB3k24ifH+oil6VWuBDPoSSq5
	 yh9N1JapCcsVi4RBlfUzB9nfjMnwwr17cbqaSfGNhZPc0NfMhkuqNgA0BleQhDnnUGk35
	 6ABOH46l9rGWR3TPVKjafqF0MAHHqiQzQTWrNS1A1qFNVjPWaMv68XzNgzvvGmWlldA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=LyUqoS3yNEJ1c+VDKrgpviF4BCp7IN8pTE1D57G6Jhs=;
	b=IRilXmVHYP9NOlwVXeanvnjjmAA6nE41Qba6XIltSs8W7BS8OjkBV+OgiKPgeFIlXj4E
	 9jNAyk1wrAq8QJsoYAqZWjsMsZ9q9RkzQ9vYl3fRp27vcus2MqzhTD8CegDfPJSYvvCnp
	 kt6HUcmxoFj4TDXJKwN+pAIR4z5A1HkNdllGgaZXrRTi6JOp+UpdW+WhAVpWDCE0EEmvi
	 pcdwMDXBNEcUWbY5V2Nw/9l95fgJwMVqgg96tyFUyyrpBezfKsFfLX4W3+wsRWtIzqzS3
	 7O3KzSWPqTa/kVBJ+r8z24HFTEcw/DDLwrVo7kdtcTOzvdsAWcgxPnJU9QokQNMuNZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=dywNtMgN;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14901606A33F
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 11:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14901606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=dywNtMgN
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso10298171f8f.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 03:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796124313; x=1796729113; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LyUqoS3yNEJ1c+VDKrgpviF4BCp7IN8pTE1D57G6Jhs=;
        b=dywNtMgNgSCZfxkm3+NXsYUQo8xZXwGSLY8+Dy3MAmV6A35xH5BvAalasp9QU05/XI
         EyK1bs3k8QhLaLPklAEMH4+NZAkiuFNGAXsT9E5mKTJdzuYGEx1K3sxGw0bq1024cCnW
         BRPEzjFrLguxEUOA83Hr4jmI3Yl+20vwN/RVE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124313; x=1796729113;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LyUqoS3yNEJ1c+VDKrgpviF4BCp7IN8pTE1D57G6Jhs=;
        b=kXNFMKza86FrHhhymu7ScWcvjU7Vc1HPpA9shJB6XqWdsnqjf87edpnDtXuFFj6jCX
         fGmwLFFdByfSfFPbSHdhj8QootBWrbIAcumkSwaCdOzrMA+3Vqa9cN7c3BorK7obqs/g
         xca1nvIUQD/ZytHlTuhwu50CxwTfjMFcCKjU/J6HY/9r4Sw2mnicG70BTZ6rv/K46ngc
         IcuBs8xp5j+bOidWOlcyL5kUNAMMrUzQfJNS/xhmovu/CxYGNNB+ZqjJideLKsGExfgU
         U1eYblVVmx416mUmjO1QJNuXw9FUcfYaI3mb7ri7/M7LVlcMKhxe397mi5/OEG2SiJPX
         Ja/g==
X-Forwarded-Encrypted: i=1; AL+hErHV/joqhCAIJh828O/0FAH61c3kaKosVakUJwdyJA0MdGWp4N3tKR2VX5oi6g+V0IdSPQCb/wOVSbnUWw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/mvZUIK1IewtwgqoTJr0ryr1by1v/9NJ9GNSQ4Ojxi5lYpGhYI
	SLMuc0Pc+mZQzi/fmTbjfQ+Wu3vl/wy5UgjYzUT5pp0z+H5ZTFa0lzrg2IahW4bpAdeXhgZ3pzC
	dnUHMzgmDepLH850Xlnv5KQ4DYdzsrSmWRQD52JOp2AjW8rvKdwR95F+wYfwcdOaoiNrbogjPFA
	==
X-Gm-Gg: AZFdTZekDxfXvy1bZl+nXv3iF5Netk5VkL+RfpJC0eBFyw8460NiOqaesc+YkGIAQDu
	1/rzNcyHaPfGY47Oq5FxYifv9+Dd7Mb39LFfn/+bz2fqJlTgk7tCPCleZG1C7IjHbhwl9x201te
	GZ57PcG9VvM26/gM51P7N/GWZ6m2JP1A0TPsGBemedhhUfNsVsad8HyHU4rTR4schJqLAKuKsG6
	KpmHtEe/SYocPxiGcQjsXNTprL2Fovwf7lXEFXgy4Xnfbehq7I/17a25WjyeVEHNdOgGYCBKmxN
	lScdGfaHo8QyX7mAaJTfbbdKTsI4vaqpNPArVAfI8gYKXL0ZnLDsTzcvpYsU1yf1/M1fLpLIrYJ
	q9UwZrzej4QA896viFri2Uka0XDG1tti37vjNsbNC05RIQk5kDufIFHA6QeHIcThpWt6Fol2/bL
	C/+IN6EylOVV0APQnaOBTvIr6IcWHXcyPl63LOfc4kw0vYbk3tQ4H9FJNRc8Wwc8KmVsI+QMxRT
	h/E8Tfxzq3A/zkCrN41dORXTMsqU4eQcncnU81LkVNczek8IynSZEyU2LkreuyoxgBlM/8nMP1w
	YoXpCXqG4Bg9Mj6n+dAICba35zh0AfThUXgEfrdRxQ72ieKnFTbBw/8ULR1yFw==
X-Received: by 2002:a5d:65c8:0:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4abb2ecfbabmr57316221f8f.27.1796124313311;
        Tue, 01 Dec 2026 03:25:13 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm69963890f8f.50.2026.12.01.03.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:25:13 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soundwire: qcom: skip DPn_BLOCK_CTRL_1 for ports without a word length
Date: Tue,  1 Dec 2026 12:25:10 +0100
Message-ID: <20261201112510.150238-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201104714.142340-1-r.mereu.kernel@arduino.cc>
References: <20261201104714.142340-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

On Tue, Dec 01, 2026 at 11:47:14AM +0100, Riccardo Mereu wrote:
> qcom_swrm_compute_params() fills a port's port_params only when the DT
> gives that port a word length (qcom,ports-word-length != 0xff).

Please drop this one. Srinivas already posted a more complete fix for
the same problem:

https://lore.kernel.org/all/20261125103825.936939-2-srinivas.kandagatla@oss.qualcomm.com/

Sorry for the noise, I had missed it.

Thanks,
Riccardo

-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
