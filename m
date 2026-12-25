Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186419;
	b=OmU9sM55EprM9swVWqb/q2NqOmK4x3t2aLSHGR8+MshgZzCrsb5jjpoV3HBs1G0JIdBK
	 UeskYbXmG5jhnp68JE7MTiZeJ2q5Pj7P9YW0M054ghwGtEy2I5SkIZI/e61ciFGclpbn0
	 y4Y9rMaXlYUhqapCcR9tNnTKwGI2C/rvNwaQ0I/xJ3Hy4OoOYMYyTapokXhgYviUT79dh
	 i+gxt6NAGpJHPZE7PGlgXdfVHnORmgxmzipG9QKadr1V+oFtzfXfsktQJrJvnwtA5BEFV
	 6/elCbJ9z/KJ7c+cVjZWK6LK3TbhiVwQB7Kw81wn6eBUIaOfyGQ1aqqkrc4gmQoo29A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=5wyugCBpo8w0ar+PrR1dbp4KbGemU1NhiZjdXVk+HOA=;
	b=E3tNv8NQtfy4vgL+R0gXDZJEyrtMlN27/KBwlqeV0aflfNh/XAVN6fU4/BtdG56v8Tmn
	 s1bOSNrWZqgQwT3thbe7XVMmu2ignL/etp8QJfZJ+Uaxl0N6vkBmvaMJ7DuIgfGd9SS7L
	 2VoIfobanGWQa5qOhs54HkCIzgmv2rZiHcQoloK6rK7oPavekt0y2zyhnQqVyDCJvbHIS
	 7PSaU6onYiw6aXoYwnjlWOEykpS7HwVnpDxCprHET9KVCAEV/EcUggL0Kad/8yTVpZiuQ
	 JRew7WKjFH0ZVg8Vx+Xw3FlcceAMArvo8XOVN0pxSTXblvNRcEUZ4bzanfsS2Dh9khA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcpVtoTr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81CB606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 08:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcpVtoTr
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7e7436bbeso28076967b3.2
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 00:13:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186418; cv=none;
        d=google.com; s=arc-20260327;
        b=mcT+wvo8e1uiw/8RpUFZS8LSpfgBhGpWNv6Bj8lZ0iHBiB1FJYTQwY0/1UerRLi4aD
         OHHH/+vGFDrW/9zgG9ecNJrAikNC0CkTVO4VJ35c91p0BruggjkTaIWgLPswHqOjGYd/
         Fl0G8pn4wTxelmgv+YtFyjrFAHgSOoS2SSdyH1acBsys7IQ625dmKjZ0lXz1ltU+PtlV
         x2FsiaBuXrhQK37ZYdp8simjvOiErvRBk6Dva7FIEG4lR4pQ+j6iFAYB0PAPrj4dzsWT
         OuH370I3s2fK7rY38e/TsedF+e8Un2xdlurrGLMv6lPcxKHOWG/aB8bWvXwZ1fSedd8V
         3N+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=5wyugCBpo8w0ar+PrR1dbp4KbGemU1NhiZjdXVk+HOA=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=rnMRZMlXUhA8KXsqGuLJ5Tp8sblnstZ89TgSXUuQOj6/TAYS3iDeBLrgXQePvW2j/6
         +yQHVLCoowDOXLi6eFLTGPGv/kZ3D4H11wMn7+XFPUAMIAT6tvdlQbuVx8GGQbb88l13
         cGp64Ro9BQtBrvW6tZVPd5U+eoqQvCxT5YFir3bBGN6XmUlJ2qIiGePbBp+8iyOoOdYG
         i9pOCZys05k0aQIVd3YwZiBiJuCQsIOv14yXUmqF1dFMP9vAInmlXzSRf5t3CPVyu9f6
         i+4sbYD3WWNYJmKPOSl+d/jwRQDKTkMFar+Ni+XclWeCeAIXxo3W7JYVpGP2Nri8FyHH
         G7Zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186418; x=1798791218; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5wyugCBpo8w0ar+PrR1dbp4KbGemU1NhiZjdXVk+HOA=;
        b=VcpVtoTrjFQCAF5k7+jjVviZZTrG/+qmuY2qFqzqP1FskkQRnb+yZztLEe9Br5mqqM
         CBdf2nnNI5TQrVsLm8Aw4+fVmUsRoDIfgkucY/OBgK1eEQ2+fR0P2gvr9lhkNtfJdC1O
         HNdbshTCdRMLjpvUMcV+cbM3Bpzdy48iS7AXc9CoQ1uLbWQG8ebcZXxkbr08IEVXAIOM
         0f59MEqgQBFRPJ0ZMZEEMr/856zS6zDCHmW3sV6ivmuKntfKvKINssyS8bTkyEyPtxDR
         pbgZp4bGTWU3TbWpa3Mt6naRAZFiYXB3NsHBvRkr/kxXr6xdOCDGdCCtr9rittAXjQyl
         xeIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186418; x=1798791218;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5wyugCBpo8w0ar+PrR1dbp4KbGemU1NhiZjdXVk+HOA=;
        b=agwvRVZB4zfEEhlefusL95d5HO/Jf5sNwZYFb02lsz4gYTrLcJ4szuRdhOnXbd7A6i
         c2mEmgkIK+2hwdNpG2cjF0aeAGxhVS5Ja19GlZeKV6wwTWtBSXOTDXU7uUPfc8xg+wee
         4C3FjnmLf54c2olzwAzCkywXZqtbUJId8ZKui06dcJGak7sXV4c5Zc6SMAUrOkdr0ftG
         RpMv384dIDHuf7y2Q/vNBScCUp99A6tFPAqD9LI0fZoQuBZIDX6ipWBEYOUyykOzPmBF
         Z9SrQZq2gCwhjaKEkpqKhTQ7klqt7zFUCo+oOI9p9riVBvWCvp+zLT36w2PK03iDDOHt
         aJBQ==
X-Gm-Message-State: AB4q+uELNUWuUrBYuXrcNYeASS5YWlEGsf9sXwmBgEBcDBOV7QWveXjy
	lG9mihmqb0qev1rQIXyxG7+uaB7Ga8bizkzJQ/MA79FUEe+kowgiTYu0tnA3wCYAjTIyKMssM53
	eVnJOOQJBBMC73G0bsdR6mKJlFZTQoUc=
X-Gm-Gg: AZFdTZdNYhCmQnu0GC4rwoKR5P11jGyV5Ch5rDUPxmj9/v/s0dyoIerFHByqk6Kl4N6
	M8g28eYkrLOTQmkv8DCP2OWUinayYqiNZ1e2jfe/EAPipM3MPwrSb8ElIk1xWDxs0FUe8eqhQsg
	RtPB7ngldJiCxX3bduHIoUeG5VJ5TRVxc1gkl74oKmkNsMMKfPs4dwidnnm3cirMyc+mqVfFOxI
	eI6zw1dbPATvYodbGeJR1tZS8HOqoNsadIEHadZG+sLqEnIn//E/gwrdGttoVFVxOWTuukI2gxb
	2WeINDOap31FVgyCQhR+m1T1cKmad3/41OknyPalP73v36jfPxf8ZmwebNfkvkmbPwD+5BScKL/
	Xaukmt2cJKNvJ1t8HkdV786IkjNpb8xEsiBpVpMbwc/5bTFxORwsovu/Jp30=
X-Received: by 2002:a05:690c:28f:b0:8b8:ffbc:a49e with SMTP id
 00721157ae682-8b9192db873mr31466387b3.92.1798186417848; Fri, 25 Dec 2026
 00:13:37 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 00:13:36 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
References: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 00:13:36 -0800
X-Gm-Features: Aa3M54rUXU7sNqd5puzUrBbrZYzpxlNfhWuqlQZxJtIbmNGLD0k5umNafA7wB1A
Message-ID: <CA+gYdc2jyUmcZOuqYWmY4i0HpS-_5kO20LPVCjhWWxCOcEx-Fg@mail.gmail.com>
Subject: [PATCH v6 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Board detection can be wrong in both directions: a board may wire the
DMIC without being listed, and a listed board may have it disabled in
firmware.  Follow the snd-intel-dspcfg.dsp_driver convention and add a
read-only module parameter so the decision can be overridden from the
kernel command line or modprobe.d:

  snd_pci_acp6x.dmic=0  auto (default)
  snd_pci_acp6x.dmic=1  force the DMIC path on
  snd_pci_acp6x.dmic=2  force it off

The override is applied inside snd_acp6x_platform_has_dmic(), so the
flag handed to the machine driver already reflects it.  Forcing it on
initializes a block that shares its clock domain with HDA; that is the
caller's choice and may break HDA on boards that do not wire it.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/acp6x-quirks.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-quirks.c b/sound/soc/amd/yc/acp6x-quirks.c
index 0849df36aea9..588ce5ebfbb9 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -18,6 +18,17 @@

 #include "acp6x.h"

+enum acp6x_dmic_mode {
+	ACP6X_DMIC_AUTO = 0,
+	ACP6X_DMIC_ON,
+	ACP6X_DMIC_OFF,
+	ACP6X_DMIC_LAST = ACP6X_DMIC_OFF,
+};
+
+static int dmic;
+module_param(dmic, int, 0444);
+MODULE_PARM_DESC(dmic, "Force the ACP DMIC path (0=auto, 1=on, 2=off)");
+
 static const struct dmi_system_id yc_acp_quirk_table[] = {
 	{
 		.matches = {
@@ -894,6 +905,9 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)
 	const union acpi_object *obj;
 	acpi_integer wov;

+	if (dmic > ACP6X_DMIC_AUTO && dmic <= ACP6X_DMIC_LAST)
+		return dmic == ACP6X_DMIC_ON;
+
 	if (!ACPI_HANDLE(&pci->dev) ||
 	    acpi_evaluate_integer(ACPI_HANDLE(&pci->dev), "_WOV", NULL, &wov) ||
 	    !wov)
-- 
2.98.0
