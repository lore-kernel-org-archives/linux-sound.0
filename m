Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653949;
	b=NXkfijtyq6Z+SCTd34wmknScNI49dK/9kWsoVF/ObEhX4KKFh14lZp1PDAFsjZAnimgI
	 yeHYlqQNKCEUYBY4VgWnAD1smPxFqbodnOwqAYqRRzbMg5VMhNINw7c+VSXqZ1SAuu6j9
	 RZS9Z09EzwcnI5yeJ5AlBrPN+8SaTqfiZpVPvfqHp03FN3jpDKfXzt0KImLzGqs1xnv0c
	 Hi4TjeBOOITWChJQV4vXCNOBvj95QW7z+fdaP/A/FfInc5FuSQxS9JUaVWOtAkg5ju00m
	 FCw3MBr5ED2q1eXpwQDXPIwytjyz0gsw0QE1ZFPgp7WhGFXk2QLt4cyXsDrj0Pa8rxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
	b=WEsbCVwuk0PWGxl4cruV0uXSDWpjapup0onzjFAxeJr30bKTcHzRlrg4fontzWwHJgNk
	 pO+cIqFVoy7nORvp1/ikBnyggZLsfVt5HamAbqw2LVO0HCj2+461aNNinaHaV+hvpE+zD
	 1G2M1hoRVqSCsey4kGipwYV+suiVYcSaZAxyjhBsalRu273UMiK9TMbcGiR7UCvcFi83K
	 HN+UemW8BGfIaJFe4cAWXLmzZ8K5VweBTTgCLxVraO3a11mYL0vJQb2qiPjmA1rj/569a
	 FpbARHtF6DaOiSZAIlJey7xts0QV21fBbK19aH3WnWQDy72wiokDNq00uFaqSHa+Zpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvnDX7Vo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F55606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 14:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvnDX7Vo
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b546061d58so7555014c88.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 06:32:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796653948; cv=none;
        d=google.com; s=arc-20260327;
        b=A3LUULmd2RSBv/CdGPteV7hPgVl6DVgZfB0/QnnP6B8BODOlVaC/h19xeBMx7iBhOi
         ESZv3M8Bpq7ZdX1NrXqH6T8j2M9ta8hyJsEegR9b9t9a+oQfH5Dj2pSDaUOcTUZhveQb
         O/s92WQ5QGe2JfL4OBsrHC7kRwoAFgqMm7DfvEkN8mtUBHXweB4CVXHpf0bDCfo9fGtX
         tcl4SFQg0IHfYQ0i4PjfLPRPdkHVyvB2x5Oz0mGZOgc6bn+cJ4BDhNwoZhvy+uhMNwCc
         ddSGuZAkrdg5iPGFLtFj0CNIaExumMm6PcJgUdlWLU6bepqcjyUYfUw5Tcv9P41V6fn4
         3Nzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
        fh=lED070wxhdCuSKAARbXb+k23ZZj1BQyU7SI3fd4hLow=;
        b=Femmuc9P5sLNGCe3yQB/kUYBC6R6zbcqbRG36BdqlKw4EONpbeefUx9unEVxcdTBSf
         o7A4e3yTlx8/N+f/YxxJ1KwCHCLrwXUc0NDG5wy+CCBZP1syjfGxEF4rbEGUqyUWvn7V
         sF6d6Y//bsIQ2EADFGuydadtdjkj9YoqkkMG5HmOCr7g7j5cJCTkS4VFRJdBbG7UO5tq
         bk/tpuXsypsjyXw8SYblnUFeB/UsFHZKi9jVZjWEo/3P13yOcmNKsSCxVdjp1+Qy8idW
         7+C6YQvBWeYGTeC/53Kr0B1vwraKjBnjjZTbQaN2xPde0i8cq0pWscOqui7gypfcMBn0
         1iog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653948; x=1797258748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
        b=GvnDX7Vo2Ue7VuY7DI8URdYq+9YVgVZahInz/+cnXRnADWTPmWa4eCE5N8mAMZYl8+
         P6OGvNH+2iRjBiqM5kHrzr+E2EE3EdrxcijXqJpMe1qMtEOFUwIZShBnSbXPvfnwVSLb
         vPX3uigAOpTTRDnfeZJY0r20kmzqk4uY/rSVXWJTTsKmjisPk8ua4SVjMMWt36opUzsD
         E1PnOjhWScJkY+XZUFCLGTTS5/AiHvSAa3RGW0Poi+b0pG0xMoC4EFhU8TNMx1n6qQe4
         lfKNa3REB6n+IqvIfBo/Yu6vR4idbuwxEgJOi+FALWupOo4ooVZcKJSXSKTtxaADpHmn
         Htxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653948; x=1797258748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
        b=XJMrhGaGHuH3rgcU48HZn5qILPgfOVaZ1EKp3gN5oQZxQTgQi9icA9eN3OpwL5dCxS
         DMwzcdh5fbTSerED2GRYWxoyr0knDBJ284BxefDB/maVb0fm5i9me+VRsWCD/Yn4PLuL
         dcihQAYtSxouIIXRRyIpn4FJG6/EUYAoCzeBBKPA112ioveOx8fs07PPCm5eJrcKLkRB
         j4l22tWMq4pSr8oE+PgNaJGtulo5bDMc6IDXOwgcdLSlyxY/hXrPfdg1iehC9BTHzXHQ
         jRhew8jRBQyS/pP3e+O90Gszns+WWaHeIfMGrM9nwAx0rPJPzFtNDJz+elVEZsI9Hmoj
         pmog==
X-Forwarded-Encrypted: i=1; AL+hErGx7/HOMscVBIkFfifgUaNib+1bVTq57npTqqnNpfaDYdreeJURHMZopIc8s/zI3YR67wopbaVBWcJIbw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+elUpDnEr+ry60eLGtR0tmJR/5lrvucSG1e3n30zQ01EDudnx+
	20gm4gMmCByZkJNHqkl72oUTOpZroUZi7cA6Ueo/ABEEZSp2OuILbFuFh6LlcjoRwS420xT1e7A
	WbuLd6pSWjcn+BD8XvZV4UbLzZg64NZk=
X-Gm-Gg: AZFdTZdKtMdkq/Klbelu/DhNCaONyXZgCTyrRAdWefelQei1jXhfvl7Ii1epvt6b/cz
	LOlT0CtNDSwKtXVvo+V0wIt3c9aadLoyXnPkJY8EgAcC97kl6flvJhq7xafqDl1opqNGTaDoDV+
	NO6c/lLQPvtcX7fupS9Eu2pcv3FQcxAj+rvDBTjgIKsmc5h4ZMO9f1U2x3A5NWRwD45oPDZsWn5
	PaOS6kye5hpCKJNQK+KQQegZvhd62yZP6q1GCvrrBR+NpjUApuwriDN+q+LWrPyDJk2r3jBxHGO
	4Qf0dxlrq6V2iGP0/3Koo1eelx/P+5zp7lKV/XGoLiDXNnoxONiitxn0zFYo46bO32X0kQer68R
	c3rGFOLMyRjjHif1d3RpfKOvG6VCRtDdf4KRBXTu3B3xMkPR5G11//hefTbqUU/l181ISR8vjbf
	aKlxamBYM52iYyutlomIJUBP6AkuHKQ69y6tM6r71GTO2sHDzliUk=
X-Received: by 2002:a05:701b:4518:10b0:1b5:a9e0:7f with SMTP id
 a92af1059eb24-1b5d70cc621mr9823549c88.6.1796653947901; Mon, 07 Dec 2026
 06:32:27 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-upstream-tegra-asoc-jack-v1-1-462865a0d2cb@tsv-stahl-riesa.de>
 <4fefe5a6-34b8-4842-b0a5-4c0bf081fd22@sirena.org.uk>
In-Reply-To: <4fefe5a6-34b8-4842-b0a5-4c0bf081fd22@sirena.org.uk>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 16:32:16 +0200
X-Gm-Features: Aa3M54rNukAjTFlRKAcEeDcx_gO-m-RkVPsCwcXgtzpTocS9HE3620txrA3tn64
Message-ID: <CAPVz0n1tEw7kvueeuQR8tjN2w33cxO8L9BHqjZ9LghHVBeDMRQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: tegra: Don't report jack events to a freed jack
To: Mark Brown <broonie@kernel.org>
Cc: admin@tsv-stahl-riesa.de, Liam Girdwood <lgirdwood@gmail.com>, 
	Ion Agorria <ion@agorria.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Dmitry Osipenko <digetx@gmail.com>, Sheetal <sheetal@nvidia.com>, linux-sound@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 7 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 15:07=
 Mark Brown <broonie@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, Dec 07, 2026 at 12:17:18AM +0100, Patrick Fischer via B4 Relay wr=
ote:
> > From: Patrick Fischer <admin@tsv-stahl-riesa.de>
> >
> > Unbinding the codec driver while the Tegra sound card is registered
> > frees the card and its struct snd_jack, but the jack detection GPIOs
> > keep reporting to it: snd_soc_jack_add_gpios() ties the GPIO, its IRQ
> > and its delayed work to the platform device of the machine driver,
> > which stays bound. On a Tegra Note 7 (Tegra114, RT5639) with a v7.3
> > based kernel and slub_debug=3DFZP, unbinding the codec and then togglin=
g
> > the detection GPIO gives
>
> This doesn't apply against current code, please check and resend.

It conflicts with my ASoC machine patches you have applied earlier. No
worries, we will sync, adjust everything and send followup. Thank you,
and sorry for inconvenience.
