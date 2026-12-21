Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881463;
	b=pIqWHdDf4IS81s47bbPpz5Gsb77ITQ7S6ZSBbQlGTjc3MOrtL56mRWFsTeXXNiuInCDv
	 mK18GmTuTnSVbaSgtd0/k6jptzUmWr31edC49vUvCyAA+Dx8iQB/lxAf+Jdl1ZDZPxCeG
	 DOAWlbxs5xHRCNHQbSflR2G4JfqltcuzJfTJrOw69ByIFzZ/i/QlWP86I23Fomq3LBXSB
	 XV+Xm5eEiPpy1iLPTEM8FbUaWaZekuLcRyhNkLCDvMROTYW3z4V/rIb3V8F3Oa/D5uHLQ
	 TlxcOVq7nwG08+Q5JcOOPG9SCe2iuzQumHIE4G/djpP2OH+1ID2Yk6Y5suBxTUxL4oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+ZZtPCHyN2YxhwWEcZ1xRwHbo/bfYwFwY5HiXN3uU6U=;
	b=qdEpL37fPNbvOHDSwd0f9iUyShrB+EwMZCgzB5bdrDjq2NilaCeO4Ub6eWZj6SSODT29
	 ckPJBoBL6H5KbaWlgSbnDo+lw1xgNWO93ST1WWvMco1KiOLejt7smeU2DznERftdyIm39
	 1+IJAlt1XbVOMCoZyZ68wYBy+m3/SJlezT6EEy6zMbN2NdXnOZc71ghUSYGFG50ie/kuG
	 B9t9B0a6SEH5/MCl/iJeJ3xjGhoEhWRNMCcOZT6p7yKN72AV0TH6doClCPCACBYHXsJfU
	 8mJzzvKP4j0z8An3k8dt5xCuzV0ie5JxFZb0tNNRfQVa5Mkx22usGRD37YzEr2JsLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O9sUDbBy;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08246606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 19:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08246606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O9sUDbBy
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aad6102a7so406886eec.1
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 11:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797881462; x=1798486262; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ZZtPCHyN2YxhwWEcZ1xRwHbo/bfYwFwY5HiXN3uU6U=;
        b=O9sUDbByPRtvUMTY50XVjeVB9ISuNyc3bGlwiredFlvog+Xt0MM4EgxN3zyqkDKRBi
         ILIDfTPXmkuZVn44Wwiun5RxfkIkthMb+9XA9PS0L4ByprYtPyLFjpd/A/q1310lAWqj
         Bsyk1jJ1vZfUH7pY+69poge9oD6Y5eUXCObMw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881462; x=1798486262;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZZtPCHyN2YxhwWEcZ1xRwHbo/bfYwFwY5HiXN3uU6U=;
        b=sOnVItvz/RCAjbsdIEdXMaX5jEu8dlb6d0R+HSb6l5wzvQNP/GJzuTG0BI12m6x8cU
         yHBTHpiPKYEp1nY1ICeP35/mcMCL8/SxOUK7kG40ZccmzVW9uDrwpSvcWkDKRjoBuywC
         fge8qwkH1vQqy5kRrchdKPa4SwYCezbGp20ibzJs8E6zrgqldD6Be19QRSC6lefMYMsw
         j6xVxdiCToaenMewvIIP/Ovy9KevGNt6YWoSBqeFUYO/zRxfnwgQiL47ATzwhqcoGyWa
         U2gDJLIKzPB6/n1Z+h//mbTy+wt1etvu/SBlMp27TVnHZyQrarU4U3U2ys8ZUZoTdXvM
         O7KQ==
X-Forwarded-Encrypted: i=1; AL+hErF9wi2hVDKzzGo3lybUgyjXkohKPaoPlbuci7j+n6xXrJYIRfY0PWc/R5SilqYDyce+8QbkKpqIOC+qdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkhNeKdxcao3s0xX/+S/bctKZQsL032xJaKQyCObZcUEU9T81Y
	SJYHOC3jXP8YqlsWgRc+/MAKFPIPnC0IvkdzVWgiC1g/8C9a+InfkLNbwENINf3b+g==
X-Gm-Gg: AZFdTZcozbX4b1HMIa5DRz5tDz3uQAON6EEqsA+/n6WL6qdsSRn3zwSvmaFSTy+l09g
	tW0J5MQ3Z8cLNoBtL14LVp42lhgd/CY/hWFfgscnLreLc/q2oYNGNHXwNV/7vOI57m+rS68493W
	cJyXYp1WUF6qDz7zI7YHvemoArx8mUiTpVIZu9hUunxJSo72N9cZiQEgTSYor5TEjY6H4dQh8zO
	MGVeMAPnKBA9jiquSL0iipDyLaf7mpJWQdhHu6xXEfUccgV1T5Rr4J0p03u1dknfioTB/Tmq0jM
	88hZ9gzXEao8pE0oFnRMIDCuKgz1HhL3wpkwKAiYwUE6ddX8XzpvBiZhM6Bine7Gm8dG/xUjDO4
	wC3fBrUPlEIYLIyIU015nPcV4OKarby8EJtU/RdriHqKNCOZPGgVlgM/5w54ZeuB++0OyunM5uT
	HwUVOMsi1bYgHF4Tzar+4JVbEGIyhFUyGNi10eYxQ++YB6E32BvvP2TnBGxMa/fjl+c5kvhbpDn
	YguH9/2ww84YxBVL35hR/LicpMwSEQiAuw3dSmZhzSA6hIzwfiZVqwLJfmeHME1h0nHc1v8rO2L
	iD6eQkobN3+vMxMd/E83YRtsm/xK73O6A/I2jUCuF/S6G+cczrTZgRDNBuD1Ld45ixPXii9WNTT
	J9XKdta9FoTQqM1I=
X-Received: by 2002:a05:7022:296:10b0:1b7:ab79:3321 with SMTP id a92af1059eb24-1c8b6996b99mr861192c88.9.1797881462077;
        Mon, 21 Dec 2026 11:31:02 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:9164:bb6f:9ecf:a6e8])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1c153320c87sm27503013c88.0.2026.12.21.11.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:31:01 -0800 (PST)
Date: Mon, 21 Dec 2026 11:30:59 -0800
From: Brian Norris <briannorris@chromium.org>
To: Quan Sun <m202672221@hust.edu.cn>
Cc: broonie@kernel.org, linux-sound@vger.kernel.org,
	linux-pm@vger.kernel.org, srini@kernel.org,
	linux-arm-msm@vger.kernel.org, lgirdwood@gmail.com, perex@perex.cz,
	tiwai@suse.com, cy_huang@richtek.com, rafael@kernel.org,
	ulfh@kernel.org, dianders@chromium.org, M202572300@hust.edu.cn
Subject: Re: [PATCH v3 0/6] ASoC: codecs: Use cached regmaps in runtime PM
 callbacks
Message-ID: <ayl-c-TCgxZxN-qM@google.com>
References: <20261221033806.102-1-m202672221@hust.edu.cn>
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
In-Reply-To: <20261221033806.102-1-m202672221@hust.edu.cn>

On Mon, Dec 21, 2026 at 11:38:00AM +0800, Quan Sun wrote:
> When a codec is unbound, devres detaches the regmap entry before it
> runs the cleanup action registered by devm_pm_runtime_enable(). That
> action can trigger runtime suspend. A call to dev_get_regmap() then
> returns NULL even though the regmap is still valid.
> 
> The three WSA drivers already keep the regmap in their private data.
> Patches 1-3 use it in both runtime PM callbacks. Patches 4-6 save the
> regmap at probe time for the Richtek drivers and use it the same way.

Series looks good to me.

Reviewed-by: Brian Norris <briannorris@chromium.org>
