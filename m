Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395911;
	b=ignUVCQJk1ncAnf0CGDvGrnLmOMOa4hrRCxtVGqtFegWjzHqPp1+tGCMcEEHdWqqkK5e
	 uT0uVvmhdfq0lbEvqAPS8NGfx8UAwy6KO39cqynuK+jIYkHw76kzXcM+kMw/eippjwRt8
	 3RJduJAJb83gewL0cjXsYa8dLWHPTe1ivdUw85b4X3MmFcYZnOdHPxm9JTrhDrUf+V4Nz
	 RKy/Oy/Ah1CzO8Nl6GMUc6f0e6ar8s7KDw2503A9n0XfQMSS3DccsJqrsFjzyIka33teJ
	 dLF9VnTYuO3hmqjYYE62HBZoBsqodwctzxr53PFz8NsbgjEkkVjoYvkKS1fv7YU2rAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iRVdfhjqq43Ucnsq/OO4mlAZ1h2tq6lbOebZtgCmKcQ=;
	b=lc9K6cou+t8mzvdReue4eixjvzpLgUrcAJMrWuv4hEySA7J1WHJK4y09MUC9eTlXfcph
	 DwCkyMN7SIv1UaHsxreDEv93uunRwTxYJiPUccIp+IXBI5rW3nBGxK/YS4E/kIKS1gLV8
	 by9HbDn83Bvx0Sgp+PjcAdOUIOyXwW85ZKq0PLCPiJsLzmuJAyDv3vytCLs9wOIvqp6MX
	 WhdrbSjboXSgQU9eqHwH90rTtp5fAiSk7jI7FRXoNf0apoyE1sdaA67pTM7cmU+ZySQh0
	 K+Jby80TRDc7U9KGFgT+zuLIQWyT1pcWTt3FIzYaBu+upq4qovS7aefxXKiZGmSJS0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6PElA91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552DC606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6PElA91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9E451F00936;
	Wed, 16 Dec 2026 04:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395911;
	bh=iRVdfhjqq43Ucnsq/OO4mlAZ1h2tq6lbOebZtgCmKcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B6PElA91WIiBMpV2lm26BCriYIjuaWcnRpwJzaPFxm0unkVgbiH6IWlNI+/08zY7L
	 iWsU0cVJE41Fo61fJT4z4JNsJ533w5mUxjaH0wjXhOMUXq+PlqaQEQWgJcPkGcHARZ
	 lJmj2UCXJ8jj9INtPgwLf1/TSbgz8E54TZG/jb3sPR2WtaxfUYE7OZHyOL+0FhvCde
	 jKU4Yr0LC/MuiNL2H5uUR+YFgaeYgJ/XtL5sYql39HVGnhjZoAeOvr1NbBsuX7nGBQ
	 goWSO1NVhFf0urQAJCpIvDec7k4h5X7I2ECpSmp6DLszfYloo0nYMUHqK5GpdzWF7w
	 TYhm0dWzhVuxg==
Message-ID: <sashiko-outbox-272090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 26/26] ASoC: soc-card: tidyup for_each_card_widgets()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87tskdyhu3.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87tskdyhu3.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 04:38:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: per-iteration out-of-line call in
  for_each_card_widgets()
--

commit eaea710767e80977fd86be672d991e7d44460038
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: tidyup for_each_card_widgets()

This commit updates for_each_card_widgets() and
for_each_card_widgets_safe() to obtain the widget list head via
snd_soc_card_to_widget_list_head() instead of accessing
card->widget_list_head directly.

> diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
> index bfde390e40002..a37472f0d04b6 100644
> --- a/include/sound/soc-card.h
> +++ b/include/sound/soc-card.h
> @@ -264,9 +264,9 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
>  	list_for_each_entry(dapm, snd_soc_card_to_dapm_list_head(card), dapm_li=
st)
> =20
>  #define for_each_card_widgets(card, w)					\
> -	list_for_each_entry(w, &card->widget_list_head, widget_list)
> +	list_for_each_entry(w, snd_soc_card_to_widget_list_head(card), widget_l=
ist)
>  #define for_each_card_widgets_safe(card, w, _w)				\
> -	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
> +	list_for_each_entry_safe(w, _w, snd_soc_card_to_widget_list_head(card),=
 widget_list)

[Severity: Low]
Does passing snd_soc_card_to_widget_list_head(card) directly to
list_for_each_entry() and list_for_each_entry_safe() introduce an
out-of-line function call on every loop iteration?

Both list macros evaluate their head argument in list_first_entry() and
again in list_entry_is_head() on each iteration.  Because
snd_soc_card_to_widget_list_head() is defined in sound/soc/soc-card.c
without __attribute_const__, non-LTO builds cannot hoist the call.

In sound/soc/soc-dapm.c, this turns tight loops like dapm_reset() and the
nested scan in snd_soc_dapm_link_dai_widgets() into per-iteration
cross-unit calls with extra register spills and memory reloads.

Annotating SOC_CARD_LIST_HEAD_DEFINE() with __attribute_const__, or
caching the list head once in the iterator macro, would avoid the repeated
calls while keeping struct snd_soc_card encapsulated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D26
