Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072979;
	b=0aBHguQX4x4qFFuWil88Ajek8NVt+tRKsvDUpWXxHtOnBHE6fbTcTT4E/km1uTEcDw1p
	 aUsJmXKiz57DD9iVg4SmqBmYR55lMQ88TS18jgPc3ap3s+WypPxcpqsE/t+gAHVPuMk3v
	 J/FMTIGOz0yFasKNONHuYDYquGviOiXJvqtc+JBsCAGSC/v/dAstRVpA9AifZXVQXweCY
	 IJbVI5Wzqz5WrFJatYxl7H4m+rXOER74g9X/v8cITFCRZoTuudcERpaoQN+XP3FuOMSCF
	 KIw8kwVOXuPoGH1bMWpKLN7Z0v3VWCPlUuuahHzG/RycT781wlhjVv5RunZFgL8aepA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
	b=3Ku+NnOtvp6NsG2D9EhZDtowlPD0AU5TuyEnHRVnKlZvtm1/wD9xd72mRCw2BBhGw2Nq
	 3v/TtZWSD49c1KhfrwLBjGQjzgLMhGCytYak425Z9mLBa2F1cgX7C93NcojZQ4flUor0H
	 dXBOqiG7lXPbuqn9xyYDEtWRWUWmxLwiCb0uEA3QtLkg7PnMnN7xY8GcIJdwZ40JykaPZ
	 NkNbzL8ZIZBMD/npdw9bWR67SCqaqu8f0FcWtFvb4DjUIw4b5N0k9h7AR6sVsXVUznf/T
	 pgSK5vPx/axOWE6gtzKGxapUqdpHaZu6QmuwZdMAIRYDkY/s+x8cc+2prfBJZP7tT+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRR4kVVo;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4D1606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D4D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRR4kVVo
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b546061d58so4095421c88.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072978; x=1797677778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
        b=CRR4kVVo/YsRHtzpj+DoI279IS+NShK09ybNWoJpxzoLtenpy6eKfcVkT8SY6hc89O
         IIh2wO/oZkfCTz1JaM4F83qgJQJ051wgocvYd3goDqNGbgj4glRFHoN0EuRb8mtR/CM1
         tKsTLX+RYVlNy7XPkPqS/CYHZO6NmwVmFWa7wtH+3f2A8pxJ9mvI7SJ8xhoLVjtB9ZEk
         zuPHGZZyxnP/3og0ULsgO7EnqGpmnzN0VSCm2/fPepq8ty751H0ukungPgb9wMCLTOC1
         z8Jq+alOySu4WG51j3kPZ+4b1OAjcaxEp7vhbjSMEzDE4EETzGxjUAQyT8/1+MuvPIZj
         J3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072978; x=1797677778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
        b=NDN6/J2LvGco2Sv2zYu3P2mtjB5RRuIEbD0jGTQGHgDmxlQmInoB1F9qiGyC+9QVi5
         ynvs03LlI08yri/RNJU/sxXhVUDk0yuXo3Ya0D3GSVjCKKP0c951On3hV0DL9bCoSYEm
         Az4UG/T1ggHshJL2mZktj8FHBJ5u2SC4sveSxo4LcLbs07aN5aiLs/635OCsnEt+STse
         74pKPG7SPVsiYdndus2pLzW+OyVd0GY645kwbidFWkAFfqLSuWbLLru5WSwYB8WjFR1k
         9waW0HfKY3bbOYeDzBctspPayl2lvZ2RdyCHxAPVT6Y0SFx2oTGbbClbO5k+QMo0wmWT
         7lTg==
X-Forwarded-Encrypted: i=1; AL+hErFhw3zWC+2bm211EyLL97/ZB33Zpec6y2gkVR1OIEvLg/Hq1yvZRkQ2sLOPKG+3XCzETtsEF7sOXZAcxA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/kKxWBh5F9WIp63KCh3pdONd6NHdP0lJzZESfyi+jbrMKfXA5J
	ux6XKD2tltmmbLP/hXAsQez5IAO379/n6Vi9iBcwA1gfwknmvbPnJ5+6
X-Gm-Gg: AZFdTZd6mtgE/Id07YGDr4m2EZjlIrK8PFhgvQSyy+Xr+Z+Rxt89+El6rRe54bMFHfi
	v/K3A7Qmgu6s+KeSVgmtIRoV5VyZx7dSCEE3H57NuoPa2UviYlVpTyzVa1CG9YF6gv5jDk/CBJt
	9NuV1b0qJA96CScN4HOU3DIfZgNfAj23cUwD3WVJsol44xmx0e7dSsLYk7f4WvFcUk0WqnoKCLD
	AGHGlev1yf71hRngmURo37jFsu26jdVyVKMqJQ04B7EJ16PkMghHP7WWXGPPtEtseYbKlS173E0
	UQRkH3WhepHyq3djHjfB1RuYDXKdhXPsVSgyPIU6otK9OOQu07UR93On631jtRLIB9HZ8MQmSrh
	BdcGtOOz5nWjfBMITbyFz5S/ZQIgPvZi12sDYf9ABpzojxuVel7dZ54DCDEktvaX09XyXtFt8mr
	ZnCnoRTVE9Q++72UToP6s3ofC1m5K17WUABcPNvnyYywJQXHZno8BYdgRqloWJnEWddBGdzP2l7
	wTs2xrzO9VIiKf3cZAXl2R1ciLhidRJjCuGZZyQZKlHkVIVJTzIxRW6HrtBVpJht/ElKrwyUvEs
	f3B118/c65C5Nzgt0lsxnhEc5WS6MeWIWPCWsOoiMCklJOTr/tU=
X-Received: by 2002:a05:7023:c9da:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b6250e57admr382052c88.3.1797072978272;
        Sat, 12 Dec 2026 02:56:18 -0800 (PST)
Received: from dell-xps ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm5591730c88.2.2026.12.12.02.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:56:17 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Fabricio Akio <fabricioakio@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
Date: Sat, 12 Dec 2026 07:54:55 -0300
Message-ID: <20261212105538.1061143-1-fabricioakio@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
References: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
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

On 2026-11-18 22:16 +0800, Guangshuo Li wrote:
> +		dma_free_coherent(ctrl->dev,
> +				  (QCOM_SLIM_NGD_DESC_NUM + 1) * SLIM_MSGQ_BUF_LEN,
> +				  ctrl->tx_base, ctrl->tx_phys_base);
> +		ctrl->tx_base = NULL;

This came up in the review of a driver that is not in mainline yet
[2], and I then ran it. The NULL dereference the Sashiko review of this
patch describes [1] happens at an ADSP crash during playback:

  1. qcom_slim_ngd_runtime_suspend() calls qcom_slim_ngd_exit_dma():
     tx_base is NULL while the controller is suspended.
  2. The ADSP goes down: qcom_slim_ngd_enable(ctrl, false) calls
     qcom_slim_qmi_exit(), then slim_unregister_controller().
  3. A device's remove() disables its stream, which sends a message.
  4. qcom_slim_ngd_runtime_resume() returns at !ctrl->qmi.handle, so
     the buffers are not allocated again.
  5. qcom_slim_ngd_tx_msg_get() returns tx_base + offset, and
     qcom_slim_ngd_xfer_msg() writes to it.

  Unable to handle kernel NULL pointer dereference at virtual address 00000000000000a0
  pc : qcom_slim_ngd_xfer_msg+0x290/0x5f8 [slim_qcom_ngd_ctrl]
   qcom_slim_ngd_xfer_msg_sync+0x68/0xf0 [slim_qcom_ngd_ctrl]
   qcom_slim_ngd_disable_stream+0x158/0x268 [slim_qcom_ngd_ctrl]
   slim_stream_disable+0x98/0x1bc [slimbus]
   madera_slim_stop+0x7c/0x208 [snd_soc_madera_slimbus]
   madera_slim_remove+0x84/0xdc [snd_soc_madera_slimbus]
   slim_device_remove+0x44/0x58 [slimbus]
   ...
   slim_unregister_controller+0x34/0x60 [slimbus]
   qcom_slim_ngd_ssr_pdr_notify+0xc4/0x124 [slim_qcom_ngd_ctrl]

Seen on a Motorola Moto X4 (SDM630), 7.3 with this patch applied. The
device driver in the trace is the one under review [2]. I can change it
to send nothing once the controller is down, but the two paths the
review of this patch gives do not depend on a device's remove().
Without this patch the same message fails with -EINVAL.

[1] https://lore.kernel.org/r/sashiko-outbox-221213@kernel.org
[2] https://lore.kernel.org/r/20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com

Thanks,
Fabricio
