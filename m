Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828972;
	b=EBm97GH8OTI08JIQV8ZChB49dSPuPbOyHvfVp/L1kffgKY0KH2G8IU595q3jfaUC6Y54
	 KdTY9Qu0HIdlRBi83IpF54uoTfy3R3yi5Sz81M2lm5NbXli1BANrmFpf09potHJunHilm
	 ou/pzq16OPb3hgngl93lO43jvHv0N8jtd2Fv9S5ZHkZijmAk1P+0bJ2yDjSBAT5TZAV1w
	 oIbR7G8jvAxQQasgw4Uu7DdAhBClEHLufO0GkyjuE7pQtqNuPAa/ek5H4EajSeLW5SM30
	 N3Emsx0vYi+yUPVJ17Q5NptIwACH6EggZTXSDJnjYqoaBQZ4AlKNIXc099wRsHMUTiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C6zA2QjcsVWn9eMYhz4jPyaI78OcVPboci4g3jn8Wvw=;
	b=fmDuTpVvJQ0tjOjmzKjdLTZ93HRlHQm3jFeCZtDTAOVJtulRMfKDRUi5kEZaBqme3L87
	 hdIox8feQTZMt4O8llIQxQHjo47R3jq/DLX2fGeQnPDu85I4uA1prPQ+Y6f4hu07Qckp5
	 pzXz4heAUl2tHHUkNEaiUgKI8w+0HJTLBfXPOvyL700J2RGp8p1iv3Db9EjMfJf8unWSJ
	 66xtFCb6sZkHhevEZWbL9o4QMlfpzaTqozPVtKelOKqA6PeCFbNSvqN3bK+OrPXxEz/pu
	 TqbY3QaBSvHN3RDx5/zzMGDuN7X3jfl62+2u2M3VvkRZY3Elk46oi6e8rf1qtPnkHJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcnJMQwx;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6483606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 18:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6483606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcnJMQwx
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so4141311f8f.3
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 10:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828970; x=1799433770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C6zA2QjcsVWn9eMYhz4jPyaI78OcVPboci4g3jn8Wvw=;
        b=VcnJMQwxQ45nnt7rnWIi6dDQeS5949cU4PDeq8ijN21ZAvPyqKVsBJ3tCSb0OGtE9H
         mPeQLoltBJcY2lLkIREqKK1kwhFucZ2+J+MxlEWs5E2lj0d8rwYSitTX5bm2g4r/Qys6
         KmXT1w+Z+xqOslZx/r5m4NLj8g5jJvntL28kgrPd8BN1RRVcXV3uQQenxitbNLS2KC0w
         3NfIrOE0YY8mnDd3+ojZMv/vQS5G3V3+H/3RVh9rpEEtzWXT6OOw2tyAy9aBZukOyx60
         /V0fXPVEDivRVIgb+fhDoGJwAQr0b6Y3DSk1e9miOzRW8lJ6NkBKuZIGPuBxaC8HBiN7
         lA5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828970; x=1799433770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6zA2QjcsVWn9eMYhz4jPyaI78OcVPboci4g3jn8Wvw=;
        b=ai5N3nMZbeJU/+XB30W/FtMOLw+gFInx8bFhg/4qt1XPZAUmqTZ3IW2SDI6fTeayKO
         lnFQ4Oq7nDMTnosXidRaTBzt8lOiU6EAzTAr4G14786BeMlqXku+QIFhki+yLTdLxms9
         JFccQHtJgOLG9BMhWiD6uHbAiH3AmlfW87BPdcgynWcG2GxhJm/7bvNKr3by3zNPSEAO
         5FfPeHRh+lcSmkc338ub7lkiAQ55Az9iGkDC8zuKnJpIN2lxb1aiB0OfMp7I8lPlKfO7
         OvhskoXLmmNh4Pnu2DGHGxv4tRhRb5QcczD382Dxd6MGQTd/z74eaI7Utoocy311gMuC
         NPVQ==
X-Forwarded-Encrypted: i=1; AL+hErEALmH/9ciu4Q7dNu8FY6WAnt4SEB4DKZpw5PMOz2fL0syefKk5HY9DfeSlAVeJ+tzwAykuTcx2nYc17w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEq5QeSHWwVOzibaYLH3NFhhisCkQMj0bCbSkR7CPySKdV3zG3q
	7s5rycuuupI3HnuXDD7KperP6a7RbmS8hcTrthW9h9QVK9Yl+FF5dRw=
X-Gm-Gg: AZFdTZe23kH+XgRAh8jzJtkorzrYWqOo4sMsoTbt9wotycqj+2VG2/pr7WQElXetB9z
	4MXPc6RmSwIQeqDoAn3lW6FavR0h6zyzpVZeriUxKzPcyrZaD3Hdl1KMUS0RTK8kbefVI9cbmCC
	kHSaEZTvU+kTUudfE5ZfQKTqenVEwv7k/Ihy1DIE4PtzR+cKRyFBGm7B4tbR6gzFLHesF6TxKI8
	P+wSWNDAv6sss5ZxUrqw02nvOetYTgRCiOtt2bCXdFwHXffnXBhHyXqdr5A38LMwITBi4Y8CugS
	jE8bT/68Wrr54hNRjCwrldDDxd7p3tanMz8Uu97NPpoTlB1CXUo0qjtV7sYBSu3gSoidEoIGZNo
	gr5bOt6HyeVzbnsooc8u/PkRNa6djoLBnocVEEBUF6NhbZCdNtAZa6MKEF6XOVG6UZ3Z3PyfS/0
	+vtqtXhJt/4uj0g1bxxMvI42oXWswfhj7aiZpnD8ljeYD6KNm+r4OSFebwmu6gFM34OzAZvziJ+
	G2L0pumu1MfVR83AKe3XEnCLgVqOvp63OO/2TA8Uclxe2IJvFDzeNQ95BZRVE9IS9DxrqoWrWJO
	GkL4zSeR/rUc+cuiBXWKK6nfqpVLjJ4aY8cpNbaStK9m+OFB4YXz86ggKoF2pDHlpMN3Kym9955
	CU/5fgP0hqdKrRIv8RQ==
X-Received: by 2002:a05:600c:3042:b0:4bd:9cbc:bd0 with SMTP id 5b1f17b1804b1-4bdcf8b0c09mr328779085e9.19.1798828969846;
        Fri, 01 Jan 2027 10:42:49 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1331873765e9.8.2027.01.01.10.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:42:49 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 0/2] soundwire: qcom: quiesce IRQs on remove and defer slave status handling
Date: Fri,  1 Jan 2027 19:42:37 +0100
Message-ID: <20270101184239.41819-1-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

This two-patch series fixes two remaining races in drivers/soundwire/qcom.c
observed on a Samsung Galaxy Book4 Edge 14" (X1E80100, four WSA8835 speaker
amplifiers and a WCD9380 headset codec):

1) Quiesce controller IRQs before sdw_bus_master_delete() in
   qcom_swrm_remove() and qcom_swrm_probe()'s err_master_add path, so
   qcom_swrm_irq_handler() cannot re-enumerate and call sdw_slave_add()
   (-EEXIST) while the bus is being torn down.

2) Defer sdw_handle_slave_status() to a dedicated status_work work_struct
   (as cadence_master and amd_manager do) to avoid runtime-PM
   self-deadlocks when a peripheral raises SDW_SLAVE_ALERT from either
   swrm_runtime_resume() or the threaded IRQ handler concurrently with
   swrm_runtime_suspend().  This series reuses mainline's ctrl->intr_lock
   introduced in commit 145d6af78660.

Intentionally omitted to avoid duplicating merged or already-posted work:
- IRQF_TRIGGER_RISING -> DT trigger fix (already posted by Marek Szyprowski
  and Birk Skyum on linux-sound).
- Runtime PM / hclk balance in qcom_swrm_remove(), clk_prepare_enable()
  check, intr_lock serialization, and offset2 guard (already merged in
  mainline 7.5-rc1: 666034b20ec2, 3a872d6a6e6c, 145d6af78660, 03f82dc5f175).

Thanks,
Nicola Nicodemo


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
