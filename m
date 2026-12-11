Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796968677;
	b=dYbHadcslX4MG473oz3SsCgFm89FSpWY0xlKKsKYHXELROjCRqMTNv2ZN+1WYdpiftWN
	 42EasJibGfwvzT3zngbYKjdkmTQ9Cl+0UFHb+FnTFAZkuxeGZI4YF3rDCLK6xvk+NqSTr
	 Ka0GM9ZjTYzqRSrNrTKC1PN5PT9U6GVSJcO/UfISeSYYTrUPfUjKgTW26mzdmfxqsJSQi
	 BdLoElvcnpQleaiBz8k8eyvM7j9gtUT3u9dUmlTlaLy5kzgg6XA0I/COiVm1iPjFrcOl5
	 D9HAbZmRgX8o4i4257XcRQrffc6q8Y6bZGV8y9WTDgBwDGu3HtjBq5xYJ4NJ1890ufw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CuIMhqHthlfDb8ihX9Y5WtWlOhGemzNAmQCe2dzsFxw=;
	b=KS/e8+n9gtt51bL3ybsOjoYHvlEeuntNNZBoMOmjFGeA23npyOzzSFsP9zhkOfmq3Zm7
	 EdJRLlrxO/R0TpP2emOB6OLKwI3J6w9vhzfEZU/2qbWhdJeL/HwcUT0QOtf3uzFivQWdp
	 OFHn/m6qjj53S1BtkrwjJ/BV/6DkmPkmfcOOiABbxyl+7wxUas2UuTZCdq4Fv+p64SKNc
	 eCZnZfJNpcDboIuSWNAndIXSweG6vIgZkHM4YjY3wYlOqHOTnk2vd5WIDzAI6GZUiHeQV
	 268AxZI3Z+J56siXU5I0UkdMbXRbclo1BUep9jCiy34ajtyXLmQOmZo9TXMIQe0lB0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfANJFMq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183F8606A325
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 05:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 183F8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfANJFMq
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04fab527eso5195605ad.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 21:57:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796968676; cv=none;
        d=google.com; s=arc-20260327;
        b=dFcPtNlLCUFXMaj5Cj07jJdbMPLR+8vC5OUhX5NIM0poGdhF+BuZyZ0Y976Gaen5un
         LWcGRyJZTw8z5tBsK/S8l4gyawYhSIqwxkU4gsmm0j1qbqiAO85+83JHA1w6wTFXdC2W
         05stu284qAOfs/CVUwyIzkPPAlga6+QXi3rGb/ygb0a0n8sYt3LEpivjQeNNZbTWdCsd
         oPXZb5ljhZnIIyl/MJV3NX4YZaB4WZ3Yf+fo2tWtDfUJYmJlGnpDrVtJ0v43CXMRQN8f
         I6fFdUP/PR+3lhN747Pi8Ju8OibGqxKcuxaB8qVAJMXTdh2ZyDQosyX3OSu2pMrTA5KR
         lKqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CuIMhqHthlfDb8ihX9Y5WtWlOhGemzNAmQCe2dzsFxw=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=qwsfgNgsBYqigMFv7QZaOJDwkE3XIYysRzCZFcZMEvcHw6Rtmws6u9FyBHmxEiqsP0
         m+Wmr2d9wIl/kyFj8HlxfmWy7qmnGPNBpJ1v3DT/PHuz6Hyu5ZiqbDJtzKJdGzUw7mAE
         OFrMbZ/jZmOweYsdbAMPpeThLfUNQpGTWIJleR6lxvNt4Wqj/YNBCR/jHX5AJgmwE5BO
         SpMlqnOUYt7aYZDyOAhlDva8F3/7zwLKWpJvJcO3XjfH9F8nY4eJH+TyAH1AXe5K4spE
         qpQXfngPfj0bp9KelQ0zkZ4yCFK05gdj83zfQUWYdSfw+n2QwcmaFJRYnM5Y1trHmI75
         rkcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968676; x=1797573476; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CuIMhqHthlfDb8ihX9Y5WtWlOhGemzNAmQCe2dzsFxw=;
        b=MfANJFMqKUEheemI75b2pDtfGrF7zMme8n3bQ9iVc+vZvnzdBShi+H4ZsbzCQb+t8f
         NP+sMAP6zTjy5rt3ou2s+LB5UU/Yat6yGmdzF+cBPVNnrOmPPHBrCGmnpPKjWo2SNgSI
         /Ch4/FHWNO/Q8zyUihSEvHHwFlY+xY+8iBvJ8sEdcSCW8jr/iGISYS/TBk7MsEZ2r6JX
         9/yBkTEBOEWxdsrSOb0OqJuh3a+5oZGBG01XzNuzd9aLfoHp3M+RV6zTJ+KfgokazKJ6
         z3wskhu+Ci0XvQPE07W/i/MsKS5Dpe5QGfULcDPHRQX/FyZZhsXr2r/CywC9K0b+eesT
         R0rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968676; x=1797573476;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CuIMhqHthlfDb8ihX9Y5WtWlOhGemzNAmQCe2dzsFxw=;
        b=ZkuA8bhC5hfW2BsjXyrMScKOU5gTS8gJj7YZPAXdIzRxVz9M/OvCg9r/EuywXMNeL7
         oYmZuDWKbzyOPeGhhszHBdyd+WAOm/IsrEkZtIeX1wNCLBFzjIp6HjXu1bHpV559C/lB
         7SQv9pyX0pEmmoVEml7XXKTwT6d8y+zSi931Ogz2TNvbkFTxXxo1YNvLGmx4TKugr4qU
         LeGZEjxY3rzsFSz6zwPco71LfzFLXHcpY0yx7ldgdUCqr6tKAyICNrvb1/U4YETpfHsp
         ldm0B/pQVcqEp1D7iAqG7df8YMvJID6vgUl7Eqq7Mto518n6FgAKvQw1AWdK4MXVZV7n
         EpTw==
X-Gm-Message-State: AB4q+uHJoHI0JCScZzY7Mq7Hx2NEBlpz5nWbm7dQnV8Pl97SMePb4ztp
	47D10ro50oEsBQ8dmpleVy/MU23y0KCCRBif2ngx7fZPq8tGGgsRIJRLqitfnoxIBYDHifSfYNb
	RrHAncAJrWArD/BkORdAzAlw3+K2m/Iov6kmg
X-Gm-Gg: AZFdTZdW4LXxZV6i7YrMdUCwpkEdt2oWza/ca3KyD3aiAA7RWcba3N73wNbXC6eSVn3
	eHSrQ+vduGg3hD59s3CY2RSenTS+5RLNP40JjmZOR8OG01ikVqozTc7hPQ7kNB3Nrmb1o2H4+mV
	tTJV9rRAwd61+ZzD17rS+3OOZ4WGa5A/32F9G0SuxSPjdI0Ma6maz3+jGTSvrqbqVvdMWS+ZMRv
	vtsgWrAU+2o9F3yn4vv4xe0YWMwHzdpRj7IRz4L4Dtsyf0z18+uIbdusF46mpCTTgfiuqsqiHj0
	Beef6hjDKwFymZnICTL2VC0LjecqRKDOC4cU3/yrZ4sqhDYDvRgNC+cTUVwQI4mURN2EkJ6e+/q
	4KXE+hY2QX5pFJ/FHrszrGbnU7jcg+P7dKFeqDelaOgip0AcM11jsz+Ja+B51wYgEbiEN5EoMdf
	50UautgXrfhxlbpgPrzzdrjOlEb0RFxp/lKZooTQM+dq2sRJcH
X-Received: by 2002:a17:902:ec81:b0:2ef:df75:337b with SMTP id
 d9443c01a7336-2f47ba0afe3mr17085405ad.48.1796968676429; Thu, 10 Dec 2026
 21:57:56 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209133851.1244-1-phucduc.bui@gmail.com> <20261209133851.1244-7-phucduc.bui@gmail.com>
 <sashiko-outbox-258871@kernel.org>
In-Reply-To: <sashiko-outbox-258871@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 11 Dec 2026 12:57:44 +0700
X-Gm-Features: Aa3M54qpxLwg7T2W-AbDRipv7Ps2hV4cZnWTqRtxQcvAOl2ritIXUKWVzFEHV68
Message-ID: <CAABR9nFbmtFNtn_EswxEF-3sxFTVxW9BF6Sm9Nk9Q3ai-o9OiA@mail.gmail.com>
Subject: Re: [PATCH v3 6/6] ASoC: fsl_micfil: Hold a runtime PM reference in
 IRQ handlers
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Checking IS_ENABLED(CONFIG_PM) && pm_ret <= 0 would still allow CONFIG_PM=n
> while rejecting both suspended and runtime-PM-disabled states.
>
That makes sense.
I'll update the IRQ_NONE condition accordingly in the next version.
