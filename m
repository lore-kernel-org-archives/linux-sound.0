Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321441;
	b=zLfe1nu+poQtwLujKT81krMCyKGT5ldFyQU+PjLLTk6h4XOwvJGSmIR0v3G4FmmnZQRG
	 lrLvFh6+XaX8I5fp+pExdae7VeYArH0v1oDSSB4nZLkokad/tqs9SpFDkOFWZyFki30qi
	 yNo9V0GW5JWSPx+N7BsypCLDUpKwXVvOztgBBUnxH4JZ1+NYNyOWAJHuUFEb0c/Gob8Vz
	 idCEMSHvyWBhvTiy1wpPGlIFhwwzX9dsaWAM0CwNdDmMxpiedtERkeTALUCkX3Ty1Rhyn
	 9/raVUtC1htJp2WZesvifzZhsgTOuIB3iEoojQhf9MRFYUQnN1aTsfEoJ4/o44KLKug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qpDUTaaQKDzgM7/DjtF9xv7ZB5jwQ6/rr+/NXaITkoI=;
	b=bpUiPZO5OaXXjosYADTIIWfjDFo8eEYypJoDLzEevzO5WTVjEfqnq6YwpRFXFki76WHj
	 0AspxDdDaTeZ/AavecBhpLcPEebeDult13k07YLY38my+UkvTsEzUqqXALGeYGzdpYaEc
	 7C82MI9w3kvNs49QTFar7nLcetke8LypF6E/n6gNGKz6BiDjkNrZFU96akC23nNkkHxrY
	 IvaCdqcxH+8Yxz4Y4yaxquv9SvJPAa/7uRLEra9NvVhQ0GNFXpA8wJwlWyhJFXqGF7bpE
	 wdAUv+ugv/wr/RMfLB/8J2KDFsDiBZ+NkeAhn2WDCXVaPh3aWb19ohMYt8P73FjFPRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BF8kHO+6;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D5C606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D5C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BF8kHO+6
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so68930c88.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321441; x=1796926241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpDUTaaQKDzgM7/DjtF9xv7ZB5jwQ6/rr+/NXaITkoI=;
        b=BF8kHO+6s18RAzilUMVMMNwb+ChJSE1lP3strcU81fwqUIr88DQzDKc5Y5aos7PLBM
         MR5eKvFZ6SXZg/Mp9rWUS7nG79wnwH9bvu2xkR5mNiwThRRW2eFxmW2/RyDB0z53tqrN
         oHSpcbqAdOQpA9fs1v8bzsHUseZYMsXQlltdXiFnjK5ZAB8xTyLwr9aPUnNBgoBNCx2S
         SnBCF3ZVfLOlFUCGjc8nSDFGDmYBVXZ06qFiVfVwWVvyRzLJ+eIVaIL9mVlOVaEwc5n7
         qFRU3Hh+m3Arx0jttDy6cuVwAqvsI6NpX1OXuZ39OnoOI35FU9BqOcpy9rJ70PvYUCbk
         TtfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321441; x=1796926241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpDUTaaQKDzgM7/DjtF9xv7ZB5jwQ6/rr+/NXaITkoI=;
        b=wQhBa4+kJaYJnaDoICbI/AHXG7PcE4W0jyo+3/Smb/iDp5/cPBnFO1Z7RymtmS7PCI
         GsrS981D3UaFoSgmiYPKGuZUnnxWDThHQ5fWh8BNbO8tt1+Jvp9HASs0hVkTn50/hHUm
         VtNUAwgtGyu/mb76mR6sBoT5vLtmVwDubD1U428cg/w8AIAx2HqGk4SL0mQ2ZTryJKQJ
         MHpXA0zQt6nh/cgMpfuhu43xn32psKQjL6iDBYSEzEuEzRYPEY46sZ5hDZVlY8XDfg3n
         dEltMcR01r3PSaVtZ1+hWA5liagyJfP2MNanNacwVPa1RRgVcVDc2kKxyCcviLKppqGY
         wdmw==
X-Forwarded-Encrypted: i=1; AL+hErHFmIayCvqjMfuwHAviGC9b7sx8mp67GzGNa0o33E7/JMAgkWq4CGXj2uN6Lvjt4Xe7Td4jbJhIVKF+pw==@vger.kernel.org
X-Gm-Message-State: APuU4Z84KGRH88x+CzaWDB+1zKbLXBK5gV++hfk0IQD7TLnSuie0KY1w
	SD5U6umRGep2X25macg5IggJrGdB0Zf5f6BoaHDY227P5Jkg08haNdFu
X-Gm-Gg: AZFdTZdukaeYfPnl5sIvbU45sAHgz3v+dOlygtUpJAMPM/R4q5fP/nBoMG5jmg9svaH
	CzwZf6e/wvrZ0GaS3GBElE6+s8uVi1NBSnVBMJeRbRO+QRwq0AILqmRQB0UKV+RvfENu3JYRr/P
	eDnytS86hTI/Jl71JuM7p8c0mxKQLBQIduifzy0zm1SScC52SxBnflaLwWQuSEj/yojggbKjDwc
	v133eTfP6RPCZYeo26YL8m3FO4IkhfJK8+skLdUWcDK0axWKQCzJVARQYSgynRuXbcmUoNIJNZP
	0H0HrroA+pegOXldTH4p596HM2d124od/rlanOxUIIF6OthcWj7g87X6P4ukm7sRh+CGseZd2Tg
	aXlbF4LwZfTXTFyubtJvPFIou7Fq4nU1GTXU4x8e8z/9tOPBjVyUrkZ+NJLQ7/Yse0eOMzGmhyz
	jZc2UIEijlwco0seuDRDM4b8cnRAOT4lnCGni4chllOua82FCCdgIiCdCph7HYM7bIN7/Nn2Tep
	7N3HV98SbFXy93XtNS5w1lXBbOxbwGsWTQjWowJgTt+k/EMOkeLuh0X5WjlLzOxkMoG37zRlVL1
	zGVuTriNzdK58LmxME6SX/u7GIOOlquFVyP1+gBD8igKWyFdIPyP
X-Received: by 2002:a05:7022:b181:20b0:1b5:d170:5cb7 with SMTP id a92af1059eb24-1b5d1707ae8mr1554746c88.12.1796321440413;
        Thu, 03 Dec 2026 10:10:40 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm163419708c88.14.2026.12.03.10.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:10:40 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: broonie@kernel.org,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH 0/3] ALSA: hda: Separate codec read status from response
Date: Thu,  3 Dec 2026 18:10:12 +0000
Message-ID: <20261203181012.5208-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87zeumtgjw.wl-tiwai@suse.de>
References: <87zeumtgjw.wl-tiwai@suse.de>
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

Hi Takashi,

Thanks for the feedback.

Would it be okay if I combine all three patches into a single patch so that the API change and all affected 
caller updates are included together, ensuring that the commit builds independently?

Please let me know if you have any concerns with this approach.

Thanks,
Sreeraj
