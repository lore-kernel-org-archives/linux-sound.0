Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913581;
	b=0C6g7zjq4rZufqjD4HOK2iOKYc+cF53OTZja6w0wci7kTN80N/ZBrDDcigJpCmBlVUl/
	 NchicfGY/rTfNq6Fh06LuBuJ12cUWrLLoQZOSo4RUjoZvGvJIz+Pam6GznjL6LlpgRJOM
	 KQmQVeWIU3wqIrxNy1VIVjgxz6DtuuYwkOvkpEBkk2eFkEa0N4es8TcyNXV1eH+0Vao6K
	 pzdZH86h23lcszI+Q5kEGSzfy2e03EFmvjgmCHw8uLJBdzI9+R4/fGdkz4hpjZ3XVOkHt
	 Mhwg7ms+gk+3l0dHjhWCv274RAzDD2MWb+pRzmMyqo4zK10nYY9uzcIeo8t6OKlPBTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=sgdDdAC0A/GmVety7PlppBzoJzwkpCXSoWBOVVrHDFA=;
	b=w/yxIbHcsZCijrjeK7GrE3TuvccxLtiENULMsYF45n7kyGMG3fbAovqfrIKwCeiPUygr
	 qw6NSEkH18YKK30fmWS935ra3QuhcrIsDOTAUI3BMg6ao8upAeMa2+9IFA0YEE4Xuak89
	 0hKpSBpSzlLDItitC/aYWbaLXCWEDNA/ztud1ZxTksrnqPZW++nQg16/hT75Jb/0MLDfc
	 5nEHzRlM6dq0DbvC/JhKGZuHYCP1WRFM9Zs/rlHE1B8O2AA1S6Zgpgfwp05dpF0jtIirt
	 gOImC1MYWP+ExhkTpzb2CwhFLXEqz9hwQat89CkwgxHP17aWBqh+K3JHk1ZqToXuOCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vfH5UdY8;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80922606A32E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80922606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vfH5UdY8
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3edaso707384f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913580; x=1797518380; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sgdDdAC0A/GmVety7PlppBzoJzwkpCXSoWBOVVrHDFA=;
        b=vfH5UdY8/tGv0E+AuEWRIDBX7XrEXt0hn1oYjDNZhp+P/WWrE4hfFoyh/kbE1H/T8n
         PrplTfKCfCxZt7CaXnSR8KissmIqHWHkrlyZ/+6YrqmWIYpYVHMTEx/h85nxhQQ+vMcA
         AtXGGIwPS40G1GNVj1nEqKOBC1k3N6WKdy6oqVLxc8cnfWO/rO2Vdgef57MTiPjfeM3d
         /Ro4Pd7+v5Xy9yanHGw8rYRgPNtIixIdxfMtd6+lRBbjXVar3+e6Po5CNl9Cs0PcKTHq
         Lf6n6UsA2LOeFmBVMGj4eYvEhupgDMUTAaEeW0c0dv8InslWlL/JdVDJ9eUhaMYQm28a
         IvNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913580; x=1797518380;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgdDdAC0A/GmVety7PlppBzoJzwkpCXSoWBOVVrHDFA=;
        b=OLBdqNjxvAHjBt9qRdTWI9VSeitBpzOYwTde4ufL+6J9TRpSxZvuvGE6YMwXPDWS0A
         /xr+z7OzsqUbjII6qjEzNETcZ55PkqDy7m5pSBR4bqcqUPf2D3PtGy2xyQ/6xyvN9S5l
         GoKJj1pSADUhH0FqLZ+Iax9j5d2CEHTRbLT+vUFLf2EYq4QpaQVophTlqrpLoNHlS8R6
         MSsANfKDNl5rGVARF3MnsGW/UuI1rQ9CW20b6mX0S0L8dcvEWRazP5H0uQy6wmPnWANZ
         O0BS2/AzzAn82zm//tSqoLeLhImLYTPpFoWcA7+Dc34LTXN0uozaBv7IAZedooG3jIpD
         Vf0A==
X-Gm-Message-State: AB4q+uEdUWG6ig6k2muJkhvYLVuSc/D2881bhWCnQnV6DQWQy7XSAI0l
	bq9+Pi4OEhE8HHmQPEaVjEOdPzuzI9vsvp4uCMl7U82yOFSEwNYOwJiEQZoIzlZALJyCWUQKuA3
	e0ShX
X-Gm-Gg: AZFdTZfJ3dP0qpcL6F7dk0Ygyhb4tujTWudUTs/lktACy96JhidL433Rkq7FjcCRIS5
	YXnulxc0KLfZRSkmDHE/ZIua5nWOlMpWATgVZ/LgmB9hhP/H7Og7veEy+jtS1KGdgL9f1NiIcDe
	/FNvFeEsuVryxHKd4sOH9GBy1LGE7hmJUqk8FscoSsE8T6jEEAWOMFEEwdEqHxezdp+BXulVXV8
	h9ie5LBeZVDX0AQY24m7LcaFaXxM8dYgKHmv4aTyI1VbNV9UywELXJP3vWmu8arCydd59GMasRj
	4T79Ik7eyABrk1EN1kLV/fHHHSqyUaTUJiCMtJ9UKETeqYAcGC09wyJTe2QAwQ4wyn+Lz4gmgVs
	HvQ2kYeVu16ByFPNynFw7p26bBvyytZoKDgKdB4FRfw/knnbdkDrp8pB1fN289wag70n8/9yYKr
	V713Ys9S8iVtrmXYbI74xHfqyTpvIToOwG78x2RFUdkH2r40hAUxvlXy6n6zEkg/2D2CU0O+90c
	joLvLpOkhlCgt8lo3H/EfwND0H9f9SzmBvfltQJjjWPYHaH/+TaVOpJIXQ9zVyVjZodh11L+bY0
	Za0PILWeaf1Z56pLGp2zvtI61gdTmMfGptl/GKeo+4+28U+Krg==
X-Received: by 2002:a05:6000:1446:b0:4d0:3569:698e with SMTP id ffacd0b85a97d-4e1b8c484fcmr6121190f8f.7.1796913579724;
        Thu, 10 Dec 2026 06:39:39 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:39 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:28 +0100
Subject: [PATCH 05/14] ASoC: dt-bindings: qcom,lpass-tx-macro: restore the
 sc7280 clocks constraint
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-5-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1314;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Sm49S5TAARw9C6q/KfUY94ftHla13VCwiCzE40Rb8Rg=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmidLqxEDjwp2cRwxKugoxqP/ooNgQtl8vfEdnB
 9TB3dLSJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5ogAKCRB33NvayMhJ0TdQD/
 48xKgtbYM/1RlyiLyiPxZ5zjq+IFfIBCzf0fOwgcXR1WLrZYnuoM7eGLcufIujxNGjCl8gOu9MMHFz
 P9qFalcLJJHK7NMOUx+8P39SIeU2fFyqPuGLDSsSJUgWTx342NMxTNjg8zpED0h13kBtDqEvlttflw
 tkvbu2CF9ye3Pg6QclRMCQFLScSGhUSL3ESulTxNaTisweIPB+5yTVeHjZqnSb022tHsBOXYkZ/9i/
 0rmI75XSgAgO5k76Pxi+wrMwIPNy9hm7CpiG1RVgGQ5icj0fO4gGueM4BIIvQjfVnJjSWxN/pWzOwr
 7uYPh2B8kWM1YQqpMi0AvkHMJD4MWeR61u4zSiyfl2Zrq8qMQzGfuR0SJHEYcrnKVMM85uMl7kfAV7
 SGPpgc8mTw5Exz9AzRWSB8oGQimKn6wVUfb/PCH+4qOsY3+M1UUZJpi/LcbRejo5BmI4RdSn1iiWM1
 DLgTSn2e+Pwt+L4dlP69W55Z/E9BYd3DxclWNHee8bt4ks9OGrrNcadIut19Vd5S1lB1YB9YHx1K0A
 tVzrimd1SYF6I5TFltaFvcgaVf8xepJlMvsxpYqUBGapBi1o2jbpE+VB/pVYqjwIY5dgjgakZh7g+g
 ANCCigqMQE4Coa5QCchias2ibl3VlZMMIjKVYs9UZ9rl+g6WJP6TC4hY7mNA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The top-level clocks minItems was lowered to 2 for the ADSP bypass
platforms, but the qcom,sc7280-lpass-tx-macro branch has no clocks
constraint and inherits the relaxed top-level one, while it requires at
least the mclk, npl and fsgen clocks.

Restore the previous 3 to 5 clocks constraint for sc7280.

Fixes: b0f98a56506f ("ASoC: dt-bindings: qcom,lpass-*-macro: document less clock when ADSP is not used")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250176@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 093343f96f67..2590d4f6109b 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -78,6 +78,9 @@ allOf:
             - qcom,sc7280-lpass-tx-macro
     then:
       properties:
+        clocks:
+          minItems: 3
+          maxItems: 5
         clock-names:
           oneOf:
             - items:   # for ADSP based platforms

-- 
2.34.1

