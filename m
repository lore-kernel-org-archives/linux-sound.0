Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381287;
	b=qGBee3OvfN6aItZHs2sdcOJraAGLfvBbpacE/P+aXIa8c53oJuJwRgyN4h98uuUEJl+X
	 QYDoE49iUOxBz3Vwck05oye90EEKcP5kxrtmDJ3yBGrIlmRS9V74IokNLaMEjav0KR5Ex
	 mLSAc1FTQsWxBIVOMMZso4iVYGS9IhJq/0rj+pe++3axBrbBxdyvtzKUmwr9LMZDtZOIq
	 PhFJsxjhRlcD3GOP37j++cYATniCm2SeVfOm71ceDEkH4JIM0SFEvYktrAjfT/M3/Xhxh
	 N6OgiRf5BwzDB6pScyM48eEBG7A/9ok6hnRxYsItOAntp6pcUlntIol+q1hQkrk9voQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=HLQ7AmxZvEYLxQjVa7JQq4uY6uEsWL6+wKPwMcVQos0=;
	b=3ZokfJxKnzGGjjY9hvR9ILAMwAWfl9LpoZTO2ffvSB34UUKwLRvL+xtQIIJIY0oRRDuh
	 WxqQ3hf553rtVlh2TKupn1YOx7Ru8LAL54p/xKl3qWmuYaA6+EHBjK5QFa0Af7Mktc2r7
	 094y32MkhvtO/noKxV3ADX0ULYv9wQEFiE+bB2RjSH8Kx0aTpZoKngOT3qKGWzX3sl0fw
	 KJG6khFhevCnzCLp0LnOEbOf+U9ixPASYaL3YZqYY40ca1quH55aSZ47bvcJ+su0j9idV
	 IcA1+HBiuFsOEqO6v1/TA4QX28YbBWaAoRRGKbmJ3vOxVzKmoPKWB+NXBMKymW78okA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZWvvGzZ3;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE59606A338
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 10:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE59606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZWvvGzZ3
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso750742f8f.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 02:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381286; x=1796986086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HLQ7AmxZvEYLxQjVa7JQq4uY6uEsWL6+wKPwMcVQos0=;
        b=ZWvvGzZ3iutBXzCgYyifRM5k4fN0zUfMJ62uZgHpg40bAx3hrt2auwJWZUJ3xQK6sc
         c9QDI5X1Wt0dty7PP9av8s1fIW+plx9JaNfPszZ9lo4A8kGWoTzg+QMd5l4Li9DOme2H
         sWFJbUVnmRf2VL+T7vEG7RnAo+SVotEMypnfggjl+EaNpEcVH6aSM0tLtZbw5cSFPkZH
         th+OAcJ2WlnYOTpM79ZPTmfbDaQht39j3FjLqei9R3j10iVUJy2DmqpuLNYrLc8PXs4K
         hCHQKdwkKgwJEhfRrnss/iqifqbTohojI/NNtuIb80j3uw+t9hNhWKhdi4naTx7+5hEA
         dxQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381286; x=1796986086;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLQ7AmxZvEYLxQjVa7JQq4uY6uEsWL6+wKPwMcVQos0=;
        b=UxlL1jLOBV+yCUjrHl8PsJOpTO0SfweVWcLAQUdAqVjU98n4wWuQmKxve4fKpFFSaF
         dK1UtJGU+i8WXho8OKJXx1lGalrLmF4ioIkF0Dut1jM4nkeYlf3TVajOiO0H/O0VxmMC
         s8jv6vnzD11QRrn/F3Y+qCNSF9IO42evP7/XGNvKPl4lbv+jUgKZ1ATAtSmmB7t6q9SG
         QyeQOJsXQlLUXJTOGHJEvdh7Ep6sAWlEmum4tHUkdLy8iEiurRtXSaZRpqgODs2+WXRc
         MfN6QRK4JxcCBKNk1ev6z/3rPD+FsPtqj1aXn3yPxVoIdB63vKK6QdE+lt75menvDVg9
         H8pw==
X-Forwarded-Encrypted: i=1; AL+hErFuq35/QNGNgrNFPHPnPualbxCOh4sqDM/lUmeyrOHyAeZdo6Om5sA9T0fdu/e194eg0zxQbN1UVk5ulg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/svcVmLr9ilzRIkYEbaqyZ6u+IUQDAdb6c8ibInJg1rninA4Rl
	bs40U5OE+oSrcNKCY+Cz7oEhNa0RyMMUWDPgVPFC783ty/5N4uuD5gaekEs6ALcQuFQTCtsGr8R
	sy07yzzw=
X-Gm-Gg: AZFdTZd9/zTtDhTZ1SIZGVfPxeEKs5+Up4WwCGv5lV4jva5wrh4jsoFpL8Ci5ncqmho
	kEtEzq1uF7T6iRGLE3JePWRegboLZvKkCi/NO8GUxRgofHcXZqRyf/pJtlmj3dCYSu9PdXs0YGN
	0KwfNdkabY+KxZ8NKnpdWjZ7Gnr66bdziyacIWHMM0cE2+qMEDOm7g6NIbR5/ysuTJjNPNpcVtn
	+7UuB+uYEEZsyp6RrkxVf5tJN2TRspYx4nzgPL3S3Zbv0YB9B/t8Qsxfk2deisZIe7v7vlGCw+W
	L7G/QUkuRvdqxjubN2T+pVJ1dbpX4PAl+8r+1YI8tkdU691yKlOxu0MGqCWm8otKYNzLnYEqXqd
	aDCrsXnVfmL67A8NcRSdDZGdFuBDjSbgnGmH9MynVy/+yq5Jh/dslm8y3df7RBKpQxGdyPZE74f
	/iF34OteCAdEm2L2vRSGMNsGICAiMlHXHgmjV54P6EKlVY2hEjogUdxUUHofiESTlo32fzqnPWc
	UUrQWqJSSRsTfqpBlez/wJKnyJXbQh7uoncr47ckXtv+2XtYzZibkn2wZhm3FOp3mo2S/zeeKsP
	+ftp30d92gGcz2DSmrOmDvwOD6OeVVxcELTZeTC5G+BE+KmGqmwvhIvKQXeapIaJeJ8XJv0YOWL
	7saX0mLDHo6o5To/E
X-Received: by 2002:a05:6000:4514:b0:48e:5d33:da5c with SMTP id ffacd0b85a97d-4d1e2a134b3mr2410309f8f.1.1796381285856;
        Fri, 04 Dec 2026 02:48:05 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d173ab8d7csm4871461f8f.41.2026.12.04.02.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:48:05 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>,
	linux-sound@vger.kernel.org
Subject: [PATCH v3 11/11] ASoC: samsung: i2s: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:29 +0100
Message-ID:  <557514c4897e4c4f4dd58dbb8a4ce777175bef7e.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=748; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=hry+4T/qfCLqZOFq5BwxR/XHri6rGFXS6FfMAQ/6LMk=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEppRmMezodkNpj8W1glMzk2ZbPknd9D3Rbfa6 Vy1Y6HZ33eJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaUQAKCRCPgPtYfRL+ TuvFCACskVz4J+QGgoxO73/uz9zDWhdXNyf7f9VgtmgGLYMEhJVQh3SksK//+GcHJ2xkmwxsHzk xp7bjwrmm3CQmLzL3Y+KfPXAf6IHTH67vS4oAnmqKcVnXaBy+V2QP236hJPhyAjnmxroTkfewB8 d3JAdLCJBmBz8ZXoF983Jc2DoG0YE2P9riU3Vm/7s4vd3WVzx0KxMjBoqI2kpVa212Dm2RRWfFD iazIbu7AXkE655K4UTZhvFjATDFaJ1bQnDWpuOzZmJleq+336G4Zge7vfe07DTpoSbhZ2oBiLbr Dp1IWKpjg2+KxPZQ0zU3D/iIqTZYfEgkaQ83PIKllOlqjga+
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver is expected to be bound to devices using a driver
override---see the respective use of device_set_driver_override()---and
so should be allowed to match via that mechanism.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 sound/soc/samsung/i2s.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/samsung/i2s.c b/sound/soc/samsung/i2s.c
index 8a938d0d79f9..fdddd3d4eb65 100644
--- a/sound/soc/samsung/i2s.c
+++ b/sound/soc/samsung/i2s.c
@@ -1740,6 +1740,7 @@ static struct platform_driver samsung_i2s_driver = {
 		.name = "samsung-i2s",
 		.of_match_table = of_match_ptr(exynos_i2s_match),
 		.pm = pm_ptr(&samsung_i2s_pm),
+		.support_driver_override = true,
 	},
 };
 
-- 
2.47.3

