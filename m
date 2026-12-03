Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322645;
	b=zHHxmuHsouKpw+t9MbwgD40Z5mzgmog3+fMpLvTpWiNhsyrWoO9KR8sSy3Pp3yXHTSrv
	 C+qh+myAEWkiXlHJ9Gsk5tus6LaIYhLFfSnctT1IKw+lxJ7ZqnL1nRh/VEghQBX17K1+x
	 Ygs8wFG7VCX3jDA/tdhni9VsXCYUA3/Pq6kiDqps6isTr+U137wJ6j4pEPs/p3z9asTnq
	 Gac8+GOWeDJjP9lg6mifjLQzN6IUkUekzr/xubOmmC28TBbD/zSgPIep0H3AajEkb+oo4
	 ECWjWC0VVWtlaIYVC6EHRSIzD1XSO8rffJmhyvaDtC2NPOhSZla1uAdNYylMiGLnKPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
	b=c3j3UBVoj8JRE11v2T6yF3hVeSk2d0sZSXW2/cdLvlLyaL7NZrmV7XKEXwWXG2LNUu+R
	 Py50zj1BlBqEW4HFJLeCSGeiCF5Wnier6CnQFvDGo2gk0sOEOUVAb/bZlWssbhzIGQyaD
	 Gkt22Ji4879j8hBbm0B0ePB6yji/uYm/2Wsm9HTnD5QCDFNsl+OoZlHYdOyJCCbKYRI0u
	 IepdX4EkznyE2y/1TR2vvmiMNo/lCJIX0iiZfeadRisxiDgpezANhxvTocw0mHs6foW4d
	 vkjbQ0vNQhUTkaora8BpCqB4m2h4eUTo9zYSPfLQ3JJjkrXUnSVNZp/81MMlT24pZqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1FzwD8Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99DE606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99DE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1FzwD8Z
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db8985419so117129d50.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:30:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322644; cv=none;
        d=google.com; s=arc-20260327;
        b=OqJwWm4SMG2iMlhuGmLQ0DdrpC/6rjPAdvwuYZzvViO99p7K/W7q9n3z3bxJHVt+8Y
         pohqzgHZKYRqNvDo21bqyEcX5xNCtgSpCiTnWql4CwyDW4txCYleqWxiBXCPL7JzT6F+
         TxlgQptcWLCZG/ews3ICGWzk6xEWis2d6aRAoJxAu+STPHWFuMKqPQKqpd59yZCE9MZW
         h1LuUvQxMcRSDcJYsMXE8oQcwl4kwktQNaJU+ENgar9L4++019Eb0W+9nt5VimpQkGwH
         58nyRwj0j4t4awEupQzX6ZKc95Aet/Hfwt+HRMNibCmkqHswOSTHKTVbj3h38+kYwlJo
         tI/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=rTuFrCk1Zb62flmKiiarBaTDKgDVQc6uE2XUROVZiC5UgTi5D4jKsnysbJbGlm0yPS
         wkiyxqhZW36yfoRStGJ+rroSjgGZognSLoj4yzDL7OSMkgoMiUFbVSL/sTn3an7XMrl8
         43QnSeWC7tZzNRLTmluy1ZRao1D0cvvmoDxz1Cgs+18ZxzgRJ1MxScz5bw4njYQVRYqi
         XumKEsv81VjBVAcjw86oW7oIJ/V3KX0e1/ac7uewvL6DFcN8qWjJgIvAC6AW4U6XzdFR
         xw9X7sH6El4L6580wK/zjrnJ1F/MiP9FJ8uVS4asM4B/uzshEqUvozIHYWxZmUWokiSE
         BOmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322644; x=1796927444; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        b=p1FzwD8ZZObWFHt/CE1v4uoCzljj4J6gtJe950UNSXt9kvSYtN5ASbvytAJXa+tWPz
         fJPvb/alP93dYCNt5E28UJutqdtiGqmH+1SfC2DnKFBtJk+pF4b7363F2weXp3Juyqbk
         a7BLFQnY35fRCxd/+gKrLU9RMyLm0vZ4CNOvSB6atyIF6l/S11ukWAZIMIWVXUF9fv3v
         RFHxn9yEdKHBMdC7p01sESLpQHZe1HBLTziHe9u+Ons0rSoZ7iqOi8dgZk3WpHzrZTIv
         hVc4p7ZyxzdFcRaKUr4qAtp3w+zS4ZHPuI4zT/p+nier1DJX6rP4iPiCmIwzYYJK0Q5T
         KVAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322644; x=1796927444;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        b=qCT2G5hizSTqHeL2wHwZHXZnT5vF270OECKOnXcuprW9OLlhF3uiiD8uGtNYqZ7Er3
         w6dfEcTWjbX3RWGRUkeSPYGx0KOYFkjJIl8/rjUWODc6uKGNdwQ1lKSOvhFxWeuHjFuM
         +ME90PgNzJim4Kwat4/RGO/VVA/Bt3u7gVee/8Ol/i+JvmkVa24USIhYjhW59eMNBIq9
         j15XQEUpxwVG+RzoutuyO4IJYvIJ2E3hFyNe/VrAuKua3aQ5DCuJpSC6PQUxV8sxf63b
         GjcTTbLUzlOoQuwXRWVMRS5Kj8HKzO0/CJHjxXpAJPzaAuQTyPzQacedzpok91uz2yRA
         id3g==
X-Gm-Message-State: APuU4Z9cBxmB5YXkVhLyo89gW97E08YvzMy+o3Je382QWJPO3Ba6ulrN
	U7hPD+mLF6CgO4UtjGVrB7I9PeIq2Pyee49Js+RL/Nbe+djix2Kh8JLwJ+avjFkVRY5cl/5K52z
	S9wGR+ltr9NMpTo7yReQkqpalTMZnBH4=
X-Gm-Gg: AZFdTZceT/pGaF2K/i/O49ZXgpwT92D636i7dja/vo/vQ1B6oiczLmhGRBj2/PS5DEr
	lDnOt668CYY15alnAs9DbQCMgNXijg35VkBTHK54I1neNc4TW8TnbG81fB65h6TcF+Xg2y4tYtR
	MIxPxgeeImN4K3jJIIpAI3MFcmCbSLV74wq67VLyn8WamtmXf310WIj+xDt/C23plIFZvBUyJjb
	laox3h1yIsLTjumvDoI3FeeDi6mIaeJWBQdXR6Lq7Ir4DFsDSKQo47hv8ftA6+p992/KVb+mS4N
	x1TtNuAcC/JKO3JZ4sEYFytmtbU1yP61He3AZvpurPeHG2nVBTz/8IwNkdNVKwfQxcyxLkVxLbJ
	3v6Agi+hoYbEL2dJk/oXzoKLK6YKQMmH9qyY=
X-Received: by 2002:a05:690e:4190:b0:67c:6e1b:84b8 with SMTP id
 956f58d0204a3-67df45042c9mr16658093d50.104.1796322644019; Thu, 03 Dec 2026
 10:30:44 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 12:30:42 -0600
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
References: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 12:30:42 -0600
X-Gm-Features: Aa3M54pHvnthvuUsfXMS2rKs2MamJqH6H8gvyPTo8fMFI1xDhdF1KAaY1qhUyRc
Message-ID: <CA+gYdc3m+8N+uSPT8NvndR4F=_P6cQupcURb2zWbB6rW6KbQyQ@mail.gmail.com>
Subject: [PATCH v4 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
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
index 4fabb38b0427..7d181cf1149a 100644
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
@@ -869,6 +880,9 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)
 	const union acpi_object *obj;
 	acpi_integer wov;

+	if (dmic > ACP6X_DMIC_AUTO && dmic <= ACP6X_DMIC_LAST)
+		return dmic == ACP6X_DMIC_ON;
+
 	if (!ACPI_HANDLE(&pci->dev) ||
 	    acpi_evaluate_integer(ACPI_HANDLE(&pci->dev), "_WOV", NULL, &wov) ||
 	    !wov)
-- 
2.56.1
