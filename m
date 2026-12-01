Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129546;
	b=p07eqA/x7/0ACBiKZmnW2e2DgbRcZTPv2KnFahgdXW+7QVAFLHOALaWzS8E8uNWpjuup
	 88s92jAsOmLGjXL5CNGTzuZGtgnySczwxSzukJ2YTmcG12E1HlR7L7qeO+REbVRGlDmYr
	 UIDPQvqgzlLhyEm5F+FjR0EfFP7VMIfiVb68SK17gby6deqwSE1s1XwfVeAFrEQmhX1qV
	 7xKlS4TfQhAZXOIvbi40BvG3dXfAVE9OfbursTQWI+tznr7gNgG91z+KZs3is+oKdwymX
	 CXUattpx1dh3uZG0XgE8CDIKzlzeJY8C2N3x3R94ZXr0EPTv1NHQJqS2lbHN70vUW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=pB8IcAeHGq9GmZkWXlLpwHq/TfIGyLEUR1ZE6fQ0lE58dTAGhTOALlDXYspXKi/BXaEV
	 093aKIDshJgq0ffAnulZtpKByQvaQHr/R6iEY9MsNlmU3YRWhsckHfjrELBHJw3+lBRVU
	 tVMu/6pb/wb2mYxFqu2Kk+gwebYytsG1Th50/kIh/440O+IgtDNXiTxnBD1pjnwuoJLEG
	 TldsR1cSZf9AlAkkqKWY+X2dN2usTGMZfiVRQyRPKlhbJ9BXqX5rj4j4TR8BRF/uEtI49
	 GU8zLSYZr0g5cJ2guKsAPrSOU9ufNUdky2dgOgvuCWCJFkdbuLb3gVbi5szh689F/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMdOfwcv;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592B8606A325
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 592B8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMdOfwcv
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso1275542c88.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129545; x=1796734345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=eMdOfwcve7f0kAJeNayc8Vo48GagllkO0Rx5hfez8FZhJIDzDKMa7bf+fVhVhkVDcL
         xxklJLMA2TuugJPltbHxWC4S78qckT37YOpPkBCJcw7ddgHlxkN8VAobVNDcHyu3jmxo
         G4BTb55VbGotr1J9mqG+b7lMeAMjfqwPaHL7WsKmn8y59IsExJB5dqRdb37/2yBGZAQv
         gjXcS2BWJ2fvekkraLZ9OquqZvy/3MypBSDyvAeZzrvK94pYcyRY/jkuiNqPuoMw6rLc
         cLrQ/vYaMRweUGibwrvscPBbirU/UGxmmqW/eplYfZ3584DvWxite+avFe5RFxTbSEpY
         RzwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129545; x=1796734345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=r+dq8X1hoGgN9qbuGEpjcXIRSxmDiXjT93t4m56OcE6mdSDRjAu3Qzp1DHZVLtTrqR
         pYaCXRH1rZmDyYFNUyu5jbAINLnRjK7ZdYw1iWmDYy+EVEGsV59G0FAItBub/bFjXSPH
         fEUPM9u8fEBto+gPMD8vPw1GQMuS3f/pVQAw4HDyVn8IMTlYIbDx6uBt7x+a/9iUb8HM
         RdHeF24f5bDkymSZUeqZgRvGT/0J3juthwRr41lfIAxi1YWoN+2WpwJ09t3nTG2ugrbl
         IqPnG9B3Mf2nWzsOaD4E6DXfTfJtIeRYFndqp4IG0PId0UkS+EABgqnElrU8lteFMZpa
         sxFQ==
X-Forwarded-Encrypted: i=1; AL+hErGUnZCOgU8Las3i2MzLz0+8CBZqGH4OBbqQ7wKa2A9Ke1Y0TZsASOD6iJkcFYj6AI3S55bM8nJdJDmm+Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8kRRjxTzRj5eZWtwqq9+Zn5BxUAhA7g+bsDDC70D8SpONBIhv1
	NGBMlxWFPI9CmrONukbvJR41D1/qJ6odcqjCg6oMsTV5nGWm2z6kWnH8
X-Gm-Gg: AZFdTZeUEMOsWM7ziS6qXILy2vdE7/Z1Ej3nt++vPBmJl+h8owQik5pVDInYfm8G1dU
	4mnUtJ1+rGN2S0Y9f+FNF/Tqrl3GKiE0Hp5O4j3DA1DwPynJFwMbnNY+KZG6ADlsauN+XeK7hwC
	M+lFKLJ4DSzypP22+XwhkterIzPdYPq1AjM4jgOdVlBs44Jg7u2Zej39o5I37yF4EiAcb9AhdZs
	JF9CkniRuiIRmNDJr7q86OWbFx52aD1SI1UQoKvwNApAbwQarDeqe0CgLCCSanQ7hMyxUp3ld7p
	pxVklvoMDHpbx6CmXDYZCM4Z4Sab+NcaSB3UKpmDTFMvmWfAaWkJ/ITrAzspDRHkIGXyaRtIg/E
	mb9U0ZlDC4i7xp+2wXT0fAQTknPp0GT4M/ExTIEO5iA6mL7HJAhgUNXO1jqEgF/7Gi5abehAcfU
	Bb94tdJzKKnugR20YRp92U3qwYV3ZFYxkGeRORbiTlmz9+hGGOj2dMnHd9nKtIk0ZYdLHiqgkws
	/zwAqPz4KuX5L50GX1eO+1unyLdM0lJkJtfKZG5BFQeTsRI3ppWM6DA8kyEaA2saxhPenD/yULu
	MAMCDRQZjo3JegfBMrJPC1wjAZDGwIqqUb8/tTSJBHOJp+ARyK41
X-Received: by 2002:a05:701a:cccb:10b0:179:a1d0:be39 with SMTP id a92af1059eb24-1b56b709cfbmr28783852c88.29.1796129545420;
        Tue, 01 Dec 2026 04:52:25 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm95184784c88.13.2026.12.01.04.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:52:24 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] ALSA: vmaster: Retry follower initialization on failure
Date: Tue,  1 Dec 2026 12:51:49 +0000
Message-ID: <20261201125149.3193-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87y0a9zax9.wl-tiwai@suse.de>
References: <87y0a9zax9.wl-tiwai@suse.de>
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

Thanks for applying the patch!

Best regards,
Sreeraj
