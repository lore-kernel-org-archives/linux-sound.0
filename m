Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798327127;
	b=yClg0q48MeKjWzk4tbqv2UJHruDN5ao4SgP6D/rqnhVtNLYVkyXVq7KojIYrpqDWgYLm
	 cAGLsnxPre8r6dfLksls0/jhZE0aQFowNaIlJzQMNpSPyE1H7dMvV9MxKpHSsR+NljQt2
	 R4Edh13u3hvVvfVJ7SRnhDYHWRnnD63/KBrMIU6tNnzlfwH7fRVOuxUJ9P8LqZDoG+fBq
	 U9IrHmAHPqQ/i+jvvuDVaLqcmCVT2J03QMGX9E72zM/AB+WfTgKVUQdffv8t73Az0W5TV
	 LVskq3iiOcE/24IByABnbu3GzNDx0y7udK24RAmMS0vA/SPyN6bF6jt/qzFIjsI6QMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jq4ndtx9ByCfkN5Olc1Np6UV18ekUP53T/wx5cT/YUU=;
	b=U1YTZieFw3P5HKv2Jwk7JIiPtd/Idf3LyF5Xk3faVsFeM9k9dDcdpVkFrgD1NgFZ0XvE
	 CPhRS8HxEYvTbQmfP6l/86iEFKd6x/8nd9MSEBcxbxMJCunhorP+XX8JE7MWrLl+wBG0C
	 kSENxlXy/nPxjPOUMypuLDOwAsLP8RnJczvusZq8R2VHslhgj5B16kOxnvfPNK4PWp9Ag
	 ZbVhvCwaVc+p6sVwyo44mMqyUVfXMeqjgOjqn3ueBKFsyObDtABKNHQrhl0jXyS/zcHk0
	 totlm8doxnmIqOjUfFOLUZ9MS2+gHZ3ZoI7SDV/3jcWePXeRMgZGpRa6N0Qbb/Z+Zwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJSvhjP0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B312606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 23:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B312606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJSvhjP0
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f1fd399234so1938938e0c.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 15:18:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798327126; cv=none;
        d=google.com; s=arc-20260327;
        b=H7n9+FRHjNrJBNqmVzT7DjF6kiFLnEhbIWabEUt/0pCaIg4N/JxEPGlptpNSQjYWGV
         L8lK0JnIq/aYXXVkk7O25hnWh3oEpZczISOGV7PfaIw/FbkOIWOJJmNpbWsAN6g9tQwe
         wkrOGwmjsdlJ+OKR4JIslqEHwuquxikinPvv2NZ5sy/uxoiUIxQ1FgxMjxDscvEgN3+D
         L4tWkZ+SUU1IDf6CfNlFigOBtz/bzOG9fDGJqNE3T6C1aBPs+LEg0uzAwGKZGQDcx4et
         QPD3btTplI65Ky9HVl1HdMCxzreJShLowRxgG4iyEECjOW1nqZehKJ0lXeyjqBllBpin
         62+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jq4ndtx9ByCfkN5Olc1Np6UV18ekUP53T/wx5cT/YUU=;
        fh=XLHsiic66lrZNvIM4y0H7S/xXS+OLJYa/QlaLeo/F5E=;
        b=WBCzfyaTBz96F1Xh4zN/Uo1eRoVfR2L5A3ZB8WmkhM2UY0BVd6ZFfWdMY5Cx/EhaK2
         FM0kEjSB4AojhiLZsz3MwMB3UpWIIvvzIfG1nIC0HTln21E9PF4F6ZumDlI1qpyYTQOx
         zEaQsKdGBSkihk1Pi40w24em12KUxPFr1Us1NGepHAAS7I4KewzCQxrKuB4Va4FwdTuu
         3HhnfLkQ+7o/kI/LWmg6DX5JedLX+a+5DnhEnKlf6hsNnbNZBh9Qo8w+zSKUXtBJeh36
         K0QdNVQlIBGiaE6vdHPPJF2gkZlFhVAyyRTSW/dyPukO8i2rghK1dLkndKT/+44y9gnY
         mSHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798327126; x=1798931926; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jq4ndtx9ByCfkN5Olc1Np6UV18ekUP53T/wx5cT/YUU=;
        b=zJSvhjP0VLrGgD0OwGGlZeCTk8VFcATef0S2cYquMxY9gAR+SPchchIwXcSsMdHhnf
         QvkyROAvhpqbZnXbdkZimvj64HeLAx8A3A3hveXXX8jz0QmL94pcxro8C6+heyYPDMCq
         os6YxGBkxdgcOgaXNETt9ioTtrUloYsAdOHv2saOodp7wrIecEmjICUvaun7FQqbAPwc
         i4iuptCgnwD8bXqt73mZ4dAwljijA//8AlNvPzDqoTg8VwKga6Jg90So2H2mqX+C64ns
         rBdCJPgERnMvSGvKty48Ugg8kZ3ObN8XB4ORoO4a+IxL39tHYlr6YwGHaxcLYRhb3Jyl
         304Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798327126; x=1798931926;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jq4ndtx9ByCfkN5Olc1Np6UV18ekUP53T/wx5cT/YUU=;
        b=ujDEKqvPLuUNb5JYUv2wD0KiPfjhI/bVb+Qm+sO9YszKneCOxPPAZRxl+kTBNnJHeN
         2Gk2neLHJFgeY7eKlIQTFerrnK0UWOPIUi69b6q0E21x6UxpuBmM8Y4q++F8KfmN3ASO
         u2q2UUciVuJgewizAnLfGSEDxkhXR3mmlC0+kHtE6o9aSf/KR8v3jBiouYfzbDR1rKAP
         6RRAsscekkov3pv0KqEGEehfl2rjqCg/Nd4LS+NEK6bbg0UW0XbmfDyHnIpoGM5rzJcl
         6PTsXVspmJc09fOKycCCGn/iGJb9s+vAyxesr4b0N00R2ZtFZyuSBWZ57sYkRdwJE1yf
         y1fA==
X-Forwarded-Encrypted: i=1; AL+hErEAm9VdpkGiDEOf5V5NupfKNV8Ion2qnurj8n11/RxCG79ts/8MFsC9YsOt9qvKeosy+zibJSmIIkOZvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFULLX0KdXKpiaL70pSfwr8T+uEjG4ui3NhBd0rFjp1y1jTSmoB
	wzXmfqYPms1wa46405wwocbtApVJZvYOfxmGORqmGD/gJ0EErysA6GHq19kw3jOf08QysIwi037
	/jMbJm75kIQf0UDNQ74FPmAoM2UTmNqU=
X-Gm-Gg: AZFdTZefun631FyTSI3VaYf13UEQMaIfqAz+JK6rNfMhM5ili0bzxrOoz8LLjVjvQph
	t2qO+iD+SEg1PyI9cgQ3AXzZ0OvuuQHd3bxP1YVlTgOWj8HIsRSAXdtM+8ilKinnFcxnZ9oWv6v
	xlpeKH1VjTm0tFy4/g4Fpm5Y18VUBbZWWRIDm/TEr30IVE5k8BJWrEL5jQyllp8GEr6fwYEOeK4
	WsHUN4AV+0DKDcgWNO9Qhmh+UJc1jCysFYiCyRtUYWRxJh0TfhcYUt2PYGZ5OPIv0QBQuALe6N/
	bQxalPU5jV9BZllGWAcTecuOhAWe9/rNkXZd1BxcUXA/uGdCzpVNtVoxprW6HRePAUZXfR6suPc
	+tJ/j/naNWq1XcZwzEcqkvWJBON2O3eRTQ193hNhBioP8fjrUmssPykJcUy1gg+5ZnV4BPFQacJ
	sTadbcNYN8fr7eA6xH0HZemnHX38WmnuKervnmQETZZHv0QCsjr9QBHd1neXZzf3cZRD+S9COI
X-Received: by 2002:a05:6122:6602:b0:5f0:3389:14ff with SMTP id
 71dfb90a1353d-5f1f4bc9fd4mr5591179e0c.17.1798327126081; Sat, 26 Dec 2026
 15:18:46 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com> <bddd0da20b95758856e52aef12801b76@gmail.com>
In-Reply-To: <bddd0da20b95758856e52aef12801b76@gmail.com>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Sun, 27 Dec 2026 00:18:35 +0100
X-Gm-Features: Aa3M54qWq73lo2DoW8qHVaNx7RCE6eES3RHxA9_DfJTCtqi_UREzGXfoaqkQ_So
Message-ID: <CAO7O_xjo1dg1dja0izaOO1aPetgRj-fFiRVLLJMQq=6JZ+hBrw@mail.gmail.com>
Subject: Re: [PATCH v20 00/12] ASoC: Yoga Book headset buttons and GPIO handling
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: broonie@kernel.org, linux-sound@vger.kernel.org, Markus.Elfring@web.de, 
	lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
	cezary.rojewski@intel.com, peter.ujfalusi@linux.intel.com, 
	yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com, 
	pierre-louis.bossart@linux.dev, jekhor@gmail.com, oder_chiou@realtek.com, 
	linusw@kernel.org, brgl@kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry, all,

I apologize for the excessive number of revisions.

I was trying to get the automated reviews as clean as possible
before receiving maintainer feedback. In hindsight, this approach
was counterproductive and introduced unnecessary complexity.

I'll stop posting further revisions and wait for Mark and the
ASoC maintainers to weigh in on the overall design and how to proceed.

Thanks

Maurizio

Il giorno sab 26 dic 2026 alle ore 23:08 Dmitry Torokhov
<dmitry.torokhov@gmail.com> ha scritto:
>
> Hi Maurizio,
>
> On Sat, Dec 26, 2026 at 10:53:52PM +0100, Maurizio Casciano wrote:
> > The Lenovo Yoga Book YB1-X91F/L uses the RT5677 microphone bias
> > supply for TS3A227E headset buttons. This series restores button
> > detection after a headset swap during suspend and restores the
> > amplifier GPIOs after a codec reset.
> ...
> > Sashiko flagged the v19 issues. I used OpenAI Codex for analysis,
> > code changes, test harnesses and patch descriptions. I repeated
> > both functional reviews using review-prompts after correcting a
> > retry reservation lost during settling in an earlier local draft.
>
> Please stop posting new versions. Sending 20 revisions in four days by
> bouncing patches back and forth between Codex and Sashiko, with zero
> feedback from the ASoC maintainers, is spamming the mailing lists and
> wasting reviewers' time.
>
> Worse, blindly patching every bot complaint has ballooned a small
> headset fix into a 12-patch mess that adds new ALSA/ASoC core locking
> and APIs for a single board, turns ts3a227e into an over-engineered
> state machine, shoves Yoga Book DMI quirks into the generic rt5677
> codec driver, and rewrites rt5677 DSP/VAD and legacy SST code that you
> can not even test on hardware. None of that is going to get merged in
> this form.
>
> Do not send a v21 right now. Step back, drop the speculative
> fault-recovery machinery and untested DSP/SST rewrites, split the
> independent fixes like rt5677 error propagation and GPIO resume restore
> into small separate patches, and wait for Mark and the ASoC maintainers
> to weigh in on the basic design first.
>
> Thanks.
>
> --
> Dmitry



-- 

Maurizio Casciano
