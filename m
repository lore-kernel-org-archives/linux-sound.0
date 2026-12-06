Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535155;
	b=aLJqTP0NBLoI7XYuFS5yMyzj5t90hfLSOH2+aqlBMU/4eKVhfy3TVuZn+hEKs6ky3+H1
	 QwCMFwtHCc5hlPGoHRGpDK1GGHHeypluP6fpaHWwHQ7HsS3jrm/QhNNrUhAJg/6VGGHgJ
	 bwN07FplhBFvjmCi+LL3RQ+Wbl5WMNXMlmMcoc9DCKXn/FHX4T449XPUxU9ojFzIUzE7b
	 HgRX15sKyRiskdxB497QXmlqFRNJAvg5Mj2MUHr3L1icPqDSGT4IhUCXylCO0OT4/4N8O
	 MQ2r4MZxItYb9hO8pz8tpulHY2ZDIBd6v+b3WPfkG+DCqMPfZdTjS8mdP4VghqsKa3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
	b=hAWL1hfWO2BtAQ5aLpuA+EHnQVOtP1yv4ysuKKWsZeNOycpnvUXt7xLynqUgtVaeBUNR
	 GSmoFEFo/thqjGGaBOtjw3IgxMsaDSfx1Y4S/8NiC0jJI47p6B5I1kIZDQx2SATO4V4OS
	 aIU37AIoNjgyh8v4QrOA5bf7LEN4wXbhKkF5/8+mm4+/Ekn3EZdpALs7OCgXcXSriPUIw
	 xofNfbml6D4aZ1eF719iT1GL7aJ8OlLbclIoiD5Uwm7+TObm9D3qMXRIRXtD2Y9RrYR4D
	 sqbqWuU+FNMdCZgz3wPOIdjtVFTnXUywa0nECppKI/vGCcnt71fSR/+wkbtYj1CeYFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3yQ8y2e;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E168606A321
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 05:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E168606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3yQ8y2e
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f02ee04378so21220685ad.1
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 21:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535154; x=1797139954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
        b=i3yQ8y2eBue8u7tnBZQXfttmWVHN4xNUgX765GiKnQzdK2PCivsayIwBAB+t5sAa6C
         G27MbG6wqNwltWYzv2HGwhx01qkFLUoj5AaS7VFnaTBJ4RXEoUKYqusJNH5MzPFf+6eH
         0qG9n4/qrWYROg8Jz16qgBQBt8Ecu4EKT6FMrGi9GF7JchCbQWzGxl/Qq2+ktKWXHpot
         X151wkd+UnixdGrQzNb22GzF4lXG5nmfKICLBlYiAEzJhnitbR9TIZO/9gP+qaDarcRF
         Rz9y5GXBzmpfYJRGubckKVBugyn29lo0aemI62XU/26FKFBehDr4yf7aG0FIDLn302v9
         9cSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535154; x=1797139954;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
        b=RcJ2KEAabqDcNs3UDf0hqW8LhZ6OW6skEkTOksoRCEiD19X7RbJJBd/a1FxXWqNqsk
         XBuVl0M4hu9twWUSti+FYcv516a97t3iFBHYduYGmgcRDGecyniJUgvixMD+RYWLrq8E
         uxWdzLVWcQ6m/SNeaQUpLuUG4NKzSI7MsAdqlfU5NXlljIxkIPrK1r9Y9Jl3PFR6fQFQ
         yDo3ziSQnKKcFoqfd3+9qGmVCprpvwiVm1u5HYLLtUPUwN0B9i+SaTkFzs27+0qze/Mn
         rAR9bGw3ff6vyI5Ms4xPp8Zh0Z99Y6swBksIaiUzz52v1fn9gOOs655TVHULsZDVjN4j
         S/IQ==
X-Forwarded-Encrypted: i=1; AL+hErEl5biRDyOvwf0gV0W0Xk7H0fQawc3celZuLIfFtriwuJpYcsrHFqOC+RCLKknO4JRPX4uevKepgZUlhg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbJPRPEGCmMdKGCerVeVO1TI/PzxZV9edb8x1O2GmAdfzzQTBC
	uqnTaWJsY+V2HejPXhk6V/QlIaNar3ecdzAM52PPoGcSnUPNfK4xty5v
X-Gm-Gg: AZFdTZcPWfbJeYDeCXLzGekq+xmaRAs9yg88j0hIRpF/DPlU3gPgk4kZlNkeLWPndzW
	KPNjVPlXoVdjQczGlhDHstoAqzbDyDShPNvimwtkTCVzBwGl94escxt/OVdS7Z75OllTqSaHXAy
	G5Lt5sTcTTp4Zn9PQ5SCICJsb63xvy0wu4WXceilG8PDO1ZKlukeV0iNMStFEmAOgWV7sGkeLqH
	xKhZfwnVUf43Fhl/K9qP/qw21QbSN736nlVu7k31zmoUiXnnDp2Km3kF8GZZ3rk0K9BOaSMa8Tk
	LE7g3FFdWralC6TSsNtE403jooNJ9vaTPGi44Ly0H2QIjDsNZ6ih/dHHiTRFCgVIY+L9IaJdXoX
	T2WX/0ehKIak7Tu/04p60MLvhfe6srrU/dgRED7iajbH6o/7hhCkr+7qKDnhHd0UYARunRz6iO/
	dHBG3C3gdphtANEMuJohTJSW25KbsT0miHX2bbHQvELLdPwIfg60GLh+qKDD3rwcvIlc6yZ7HMp
	e+IPLFwUVbRTJ4YM8Oo8Bn2kqGKTgwg7luxuuuMYCRZVg4KnRNjdUhE9EsHsh6l8WxpJYU7dQ8H
	ur7CI8cIsClIMebYxyHQqLnnJGnIZ0NOiXS1HbGPotPPTUlzdO9z7dcKf6B/jJkzpuy3Vom0/+j
	zh4kbvj8cwlZ6sUD6nxQ=
X-Received: by 2002:a17:903:2286:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f1ba131ac2mr77760555ad.20.1796535154258;
        Sat, 05 Dec 2026 21:32:34 -0800 (PST)
Received: from LDYT9Q2G2M.fudan.edu.cn ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa28sm32811875ad.19.2026.12.05.21.32.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 21:32:33 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] component: release match data on add failure
Date: Sun,  6 Dec 2026 13:32:26 +0800
Message-ID: <20261206025500.37999-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-2-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com> <20261206024833.37825-2-zhiqizhangg@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

The double put would happen if the older per-codec match allocation
patches were applied on top of this core change, but v3 supersedes those
per-codec patches.  This v3 series is based on current master, where
pm4125, wcd937x and wcd939x do not drop rxnode/txnode after
component_match_add_release() failure.

So the submitted v3 series does not introduce that double of_node_put().
The old per-codec patches should not be applied together with this core
fix.

I agree that documenting the ownership rule would make the contract
clearer: once compare_data is passed with a release callback,
component_match_add_release() owns releasing it even when adding the entry
fails.  I can send a v4 with a kernel-doc clarification if preferred.

Thanks,
Zhiqi
