Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853733;
	b=KM54+Gf/7fOL7QXumv+RqMmA+b+rcKkAcErbJMkyAKj/rgL/McDfiU8DTf26LM89DRWM
	 9mKp7eCpkhfi+1o4iKgO/pUuCLh55qT+XZ6nECLc0+I43QmTM5kg+r/TKfp6tH9DvVxYT
	 S9dwq3RNRJkFBl9Bj7pT1rKVfOsnFr/6CbRiuAOsOtx2mhj5hGzmWhO9gJmYxRYUoh1dG
	 h+MPsCl4pW5rX9SsARdg+j+Zj+GPYT/Lrd5noAO/vyFNSJbD8qjoQoHPBc3PJPS6Du6Wv
	 mV6gtg6Zub25Zf6OC8LGSsrEmGoSRG0jvCcdJqPhh8YayPrv1f55gqj5AVhIFteuhvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
	b=lmp0SITHy+LfyPI5ciUtOkKZfkA5Sa93D34c+KyjMEU4o4kyTqwwjrsX7IfGtf1oSnKq
	 WY0hB3BJQHRUPPz+iPJAqspm0n/xbPJfNa4Wk+ATD9u6p/1LxLWpnvkyqCv0fagqRXFeK
	 KMHY5XXhlpQvSG3l7/GwSUHRo60z2ULhh/ovXQisZrdK83YrQCQLEgBwnWI/snCe6E64Y
	 KQdDXolSSJB4PoKiWaj1boY/0Soj5CenCKgVnloWEBpYFHYxQTgMZcjlLCLo21y+VcjmL
	 tH3LJYhB8qqCG45PeCAmjlL/IKixVc4o0vD4gBlRhDI3iVkYhuoDz+eUALB1M9cnLIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nsczE/Ue";
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF78606A332
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 11:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF78606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsczE/Ue
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1969916a12.1
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 03:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797853732; x=1798458532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
        b=nsczE/UefO0qIrZiHuTJHHjMaZzsdg+hjiGVz4KwP0yd3lDGyX8j4WCnorNjR4ICf7
         2wM0vIkZX1+fNINZGvR08FfedSseymcbQe/nbb+uoNtjM42keZqaMS+qAlOgMhpC6WO/
         yCk1ECGmGKPi6aGxwt7oqGqxm1D7ldmbBRYl9S5ovhqxqi40fgLKuhWGyQx/r/1YptbA
         4UlAcW5PF6RjdoBUIabZRWZ8a2BSj0GSLI/G/n2D6u/3fmBLJG6oWEF8rufWjH4VbYr6
         OwEdENucGdsiTCNxHEyPoG+49IxhAfciKcyHAfarX0JRxsH2mq+g7UCScCtutEJw0Xr8
         B03A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853732; x=1798458532;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
        b=g3KkKIZheGmTa8DeP89knCM+yV6pBDF7xWq07YgiT22LWewELt7zfK62bvYrnZ6JZ4
         5xxoQtrFotnl9X1+x/OsQ9fQ02lGUcVsvSgqz7108S+XIr4uwm5BHIsGs7znwCBrRNog
         ECV3te5sNU1lNWfvL2wCvrorRychHjDy2eXvfNiUW2umMoB2oi4fcZCxpVFCyIckfKbr
         sVkNgxZQQYBasK1lp7CwJedb8PFF/wndQIJXLvYIDm3bXQwPnwlfjOdZ+yL+UPXF+jFc
         Dsqoy6yuB9oxGvt6vNUn3QkHj4GIo4cqUHs47wo2piJtzJs7oRBtdHxbjRZjxHwBD/kH
         0eOg==
X-Forwarded-Encrypted: i=1; AL+hErE7OOIm2mBYjbi+xFnRddoPVOBc8F4UdcgEFzZOWtrg7RHrgVLw6Ypy9+6gCseOwyUtIQUlcoNpq2auvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqTezNxlaDPQy6LF+ZCKDBaFyHQMV7NmoHHqTHo832fmZtUSyb
	oIJRDwBuo/+c6zWgDG+7v0TAT5tJl7dHmAv5YFRMaDOMUlbCIz3Tm84=
X-Gm-Gg: AZFdTZdBkYqoJBNSpP5qLaaeOCbN6nsDWr7xRL2wub5a5yXxkrM4oHzdXAhECYBRBqN
	bmxdvVxIq2C4cg1rElAh2O+AVEiMcXyD03LVwjOrfs7h644OLfjnqXgPICuq+q0xivdZKuInp1m
	GGoWtFFB4vmxXxYGvjlOY1ehmOOzeEQi5M4urIAWHQDO+8FEIIe+qgQqcMynlChEZH2C6ZDpprC
	Asm8p9a66r0IkDA3/IqQ6CWfFwR0F3VIDbLDrgh6TMVJf0EA1Zab55K+AogVNTcOn1N2qhuNvdk
	6gUlpYOnBXU/GhowevYHflkfvwp626KHXrVClamo+wDUnC8djXoykrRLgRAf3i6TG8IQdq+Bmgr
	m/6FvEI9KvVLQ0r+xFnxRyzq+GpJtqZw62wZ7KC/6r/KqvqYlvtZ3K22GgS7n5MrxPsVAFUl7PU
	fyE031QBFluiN3FvSGKu9xd/3IB+cOwp2Ou10P8zNYryaCqw+bS1SkLIyJ7WpJqf360t78pCQ7G
	RTVsLxnZFj725NUCncxqG+Ut0Gb/3GfcEDvIrx5tqMuIcpFRLKzvflyX9ZyTfH8N8H1M4ji7534
	H/W8r2jr79ovnfpM+JYxc86QMQERJTKj13OvIzHq/H9ncIat26QZevr3tdoE77teuhi8+Of4F0o
	3bNh/YC4redgiv0OdV6VbIAcM+3iA8jnHvX8=
X-Received: by 2002:a05:6a20:7f9e:b0:41c:2370:1961 with SMTP id adf61e73a8af0-42cb797ea14mr5334097637.75.1797853731900;
        Mon, 21 Dec 2026 03:48:51 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:896f:a0a7:24c0:52b7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fbcfsm5604312a12.25.2026.12.21.03.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:48:51 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Jarkko Nikula <jarkko.nikula@bitmer.com>,
	Sen Wang <sen@ti.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: ti: omap-dmic: Don't put the clock returned by clk_get_parent()
Date: Mon, 21 Dec 2026 19:48:45 +0800
Message-ID: <rc-900-20261201-vc-412-4fdd91e4168d@gmail.com>
X-Mailer: git-send-email 2.50.1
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

omap_dmic_select_fclk() gets the fck mux with clk_get_parent(), which
takes no reference and returns the parent's own struct clk, and then
calls clk_put() on it. This drops a clk_core reference the driver never
took and frees the struct clk that the mux's clk_hw still points to.
It happens on the first DMIC capture after probe on omap-abe-twl6040
boards, which any user who can open the capture PCM can start. After
root unbinds and rebinds omap-dmic, the next re-parent passes the freed
clk to clk_set_parent() and puts it again: a use-after-free and a
double free.

Remove the clk_put(mux). The mux is only borrowed for clk_set_parent(),
and the !mux error path already does not put it.

Fixes: 573eda59c772 ("ASoC: dmic: Fix clock parenting")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_SND_SOC_OMAP_DMIC=m (object only, no new warnings).
Not runtime-tested.
Trigger: the first DMIC capture hw_params() after probe on an OMAP4 omap-abe-twl6040 board (any user who can open the capture PCM); the use-after-free needs a second re-parent after root unbinds and rebinds omap-dmic.
Found by our LLM-integrated static analysis tool under development.

 sound/soc/ti/omap-dmic.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/soc/ti/omap-dmic.c b/sound/soc/ti/omap-dmic.c
index dc54162f2d6b..12ac311ee970 100644
--- a/sound/soc/ti/omap-dmic.c
+++ b/sound/soc/ti/omap-dmic.c
@@ -345,7 +345,6 @@ static int omap_dmic_select_fclk(struct omap_dmic *dmic, int clk_id,
 		dmic->fclk_freq = freq;
 	}
 
-	clk_put(mux);
 	clk_put(parent_clk);
 
 	return ret;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
