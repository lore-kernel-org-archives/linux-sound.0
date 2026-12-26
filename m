Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297766;
	b=XXOJfJiHqUTrCMrjn4qBXIzTkAbXvAvH45IrjvKbLDJxeqkybbC9ijmMnGvZ3IAoTk06
	 u6QvvbeTa2cB7HQLy2+TZnVkblE+Xd2MXjsZ6j2MqWYlY/l94IJ+uOgDEyxit195lkbgA
	 Lo7iZjsFL4nL9aAI3SSfYzOD4Uyw/IKUI0O3Ny4S70oQvWv9eXOKzXp9hQ+BNVN7mBGFx
	 e2RQrZM203ExdDvJwZsOCp+qpXjHKRJjW2GdmR99dMetCtC3xUcM6I57YSDhORWOmQFRX
	 YNpaSXD0jUfp5uWCxYXJkP4xrzFR/8gwE5NKFsn9I0C+6coyetYGUuEB4QV9OaEf+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=WD0GcGXaIoS7YyDbXZvkZuUgSAFBITXVuCd63HUmLVY=;
	b=3ztf5pM0GcfO0NYRtTAmFN7TZwK0Zlg9ubVZ66AAUsklhVwrTIMiw7Lt4xJMyS/WjW+l
	 N/eBlKOkKBbd3r/bDZRBHlYHn1RRvczgc5kiD5iYFUWx7Aa7oKB7TKxxYCHt00Tuuuiy2
	 H7BPJb1IRxha9t9UdWG3tBYYqfOOitK9fLF2KwXf1Xo/I6kwAkKSG3tkg7UIV9ZKYS2ek
	 /KqiknSL4b/nu+lNVwvLBQtMSCBx5/OmBgPT3PjrqzQ2XpDfwgYM3bUOi9Y7NrfrKVb1p
	 REck3ys6ZQzDRroe8B2WlrwrJomXkCNzzcoZOLxEnUILXxJiwcRRtcBTTAu3QYLFzAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m87F8oVj;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8184B606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 15:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8184B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m87F8oVj
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so34772385e9.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 07:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798297765; x=1798902565; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WD0GcGXaIoS7YyDbXZvkZuUgSAFBITXVuCd63HUmLVY=;
        b=m87F8oVjPba1TOjiC3I+9wnYWu3zXffXp5v5U0XGPbnvVDRhha144eRH7L0acN0jpG
         d3JQZ7jyXh/cVW0eoOWXsca8K86FVRuD7wZ7gVXYB8b//CCCo+JoDNqayxmO+USIO6Zp
         2y9YHOAakcAZY//PEgnvXlMVpFlMF4g1G05MjK1COIi59EUX1TJeYcLfEn41QnFUM1KB
         QBxaWR5AHZHyX6hT2XYCBX+J8kS6ijFQxjA8wWVF/J/NoZLHDG9zK+VBN+mGKReuU/Pg
         sFiku8ERJ39T30HRiaxn4pH6jvzFiaFV1kfFqRllUFrH1TFVrKTa6iq5AGxmMBsRzgBN
         HprQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297765; x=1798902565;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WD0GcGXaIoS7YyDbXZvkZuUgSAFBITXVuCd63HUmLVY=;
        b=QFrzhEO19pTFGfi2Csb3yLVg0mQd2u4gjH4YTA/ojXzja2TlFgx5OEfIHw47Q7HZvw
         LC0Hsp6jiWnef8A9wLEesvDZMEQYcXy/Oy6L7By8W4t/xUB/TuK/Unh0G5Ewc1lxGLVn
         7XbrgwykY+f8fU0hvF9dNM508OIcRuT1cTrYjuH4WNow/1YGAdVvgLWoAi4zqAHiOvpT
         9BJeTys/npHX4jguewKAIDtSmo02fdizLG5pWPvZ4UbBslQny6arKsWa4NYzTet1Rk4B
         5WZhW0oXo311z71qGPuzJzU1Nos1HIJ7c96x45ZDN7V3sb3trCTm+xy0W0h+9MPFXkXy
         /jgQ==
X-Forwarded-Encrypted: i=1; AL+hErEHJW0jJL9E3lIUaRnNQjk4TZbtF1lp1j+fO0J49NgrWTDCvKWnqaap2GBP7lfnAM2yM7I8g1aGMUSh9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHOCpTYkQk4x/wZ9kEj5fB8dXa+51cyV8rSW1OzGnmoyRaZ23u
	skbkM3UfP3Nur01wYNCszNr82NasmbR1Hm4Vc0iRc96Twur+UY3jSBMVd4g5R1f7
X-Gm-Gg: AZFdTZddz5s1Jg5MpnT/e1elPjMzCTXl034pZO655gUC9qLEanr74S7QjScbpWgJiQN
	nDeOOxR/54/L660YHPOgQ3XlS0qucAXrdEdfoH5A+rs7T/2OYDPm94Krl5HGURj181voRrVmbhk
	4hehmYj7jxh8OsqZJIOTS8kAKMg5Sut87d3rsK7hk0cR+wmMIVqJRanXLVauvC+h+7XSSv2xGae
	RrOONyeIl9s74uaY11/MzkEqJLAyNQYa5CBlovvtpY2VHKH75xYLEkMp7OrPDJvodKsFafkSDre
	njLN86Jhzpnlj10AQGPITvwrwKGccMFyuo/mLP5enyZftcXIEgitB+2mzyGaDMqaeRWlV/XJR8p
	vhKzWMcspYwgDB2pB2lI6kNeG+RHNGNA3JoW8lsR3wupm7Ld+dC52m766Y/4jixaGMwOEwEhDob
	5OZA5bWWO85Dd9VDCXCTkcbXDZY4uqfw0dW9B8dxhWd66T71LOEy8uPSE/B3PKV3SvBC4CpC/yL
	WpRIOsxgL7GXuSLkxjn5Rq8dU39T0MsaYZmzNOT6ArEkuWth0z98ew10c//2MUPFpY7AZnSEN6q
	MeD2TGZiPAyiIeI8OIFHqeuHYl+qYh3RFXWUanNSn+583AVAb8W7nwUfDqx/OcZVSm4MvUx96u7
	zoDBxGyirpoNcY8LW5iMvxUB1LXNQskrnduZfng==
X-Received: by 2002:a05:600c:a46:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bdcf8bff3bmr231037235e9.33.1798297764767;
        Sat, 26 Dec 2026 07:09:24 -0800 (PST)
Received: from [192.168.1.11] (a109-51-194-97.cpe.netcabo.pt. [109.51.194.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm47299302f8f.50.2026.12.26.07.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:09:23 -0800 (PST)
Message-ID: <7e0ec9acee5a403a8bc66bfec4cd64078a46e7b5.camel@gmail.com>
Subject: Re: [PATCH 0/2] ASoC: qcom: fix PCM streams on MSM8996
From: webholt@gmail.com
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Srinivas
 Kandagatla	 <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Mark
 Brown	 <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
	 <tiwai@suse.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, 
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Date: Sat, 26 Dec 2026 15:09:21 +0000
In-Reply-To: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
References: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Dmitry,

I hit the same regression on a OnePlus 3T (MSM8996 Pro, stock ADSP
firmware) and was about to send a fix along the same lines, so I tested
yours instead.

Tested together with my not yet submitted OnePlus 3T sound changes.

With both patches, playback and capture work again: speaker, headphones
and microphone, in 16 and 24-bit.

Tested-by: Vladlen Grachev <webholt@gmail.com>
