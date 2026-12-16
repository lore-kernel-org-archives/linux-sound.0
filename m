Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410575;
	b=WAUisUgqy6xyb9LzqGyQtHWSAb7YuXh46Vhys10NYB7O+FYHfmmkOATDC8v5W2EWFbmD
	 LYfZMefTxIcPoFvGOmxf8qgi9wuYIMGUI+bKZcZwhxzqKCF6yk2VIzjpW8naGygJKlHCM
	 O358vjBjt2jRGFF9HA8mF1b1DTg5pPJnncJL0rUrHbq2OUetsF5yZ2aB3mJmZR13FFvSi
	 Kbga9P2oudkOyyuCEWeOOOy07tqSPNCrjKtMfLIqpG7dNRUPdB0aStYBS8SJDvRZr04rz
	 PM+avAI8gQ0jx5hHg19YexDEQJ82qNUAc8nhxFWauMl3cP7HSiErFevNHOzpg74Ei9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410575;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E2Pyn8+E78k1GNScbgCj0KBcBe8Ynlp55Ouc0J1LDXc=;
	b=MPbH51TXZUutpUrAPopH+Zd+P29v0OIhokgfnNK+2zhV+6JbHhaSGChR8j7drOdIdG69
	 WZubOwwW7axO0dfuzSgW0baN2Z+cjgL6LIN1yRWKMYk7G4YK4hQVtkFPSKiz+Cth8LTf3
	 5NKC62vsdOvQAcuERcS2vc1GJR7krRtBZrTFPT+3/l8uBIC42axFmS8yYZ4eYs6ReO7hD
	 57cxwqPhGnTyMMezeKHRzFBDilQ1fEN4fIrZkmha4IxSRKWZfW+HQz+n98Ihh8z7TFbRu
	 ykxzk0xISHl85vO3ciCZ+asO/Fv1UunJkGyf3zzCN5bghT4Tmf/6GLANy1r+/Tpcz3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhVm96Ik;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54BB606A322
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhVm96Ik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A46F31F0156F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410574;
	bh=E2Pyn8+E78k1GNScbgCj0KBcBe8Ynlp55Ouc0J1LDXc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MhVm96IkNm5C0TKXb+AkVYRmYmGJp7Y0LJQ3D/0WdU3eLmpWPzizONx521onugbD7
	 +C51CJS/IUBpeqhFQAZ9dCN1VAlbxGtez/IK2qqh2x+VyWia9sab/loKwTrVfk1m9Q
	 YeJOAuv6HfRu3JKvk31vQPDzbD3I8tiZxpC5rMdN3GZ8tbvQsKFXcJ/9AdBXO8luSP
	 PPYOAFVWzqlg9qU10r0znoL8iOOcmjJoLL1CfVm1G1xk1Nkw9GrMoVwgIWlpzHm4+r
	 9CZL/4q+D0L5iYC/FZL0oYYK6CY6cpAKILMUdZoWuJiG1bfedBzALimnvnFHmZHz6g
	 i23mzfphe5oWg==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b471f641e1so19453031fa.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:42:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEfzso7jZPQRPvtKcMi+kZ0EI43OmKCzkgOV6DQpd6EI3Esm+nSiekttOybQvVywNT9RuP4HrvM5ZlKeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ3N3/n3xnO/rNeL/pXJkieRbm5Ztc/f3xgDGcUX+SUyhJqN63
	rfaoRdWQX3qaWLGsC0xXLnAP6/qcZmBklVcENbJkbnaM+k67KxsQbdkU4yPVztqlwugJ6WlK6d6
	K2l1kWZWLHYCaOAwuRc/7t/FFfcddXSo=
X-Received: by 2002:a05:651c:a163:b0:3b0:4980:a11b with SMTP id
 38308e7fff4ca-3ba0b0ce815mr3686161fa.28.1797410573444; Wed, 16 Dec 2026
 00:42:53 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com> <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
In-Reply-To: <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:42:40 +0100
X-Gmail-Original-Message-ID: <CAD++jLk1mC3A-dk7QVqb8fLhiGVewJSAOKzgBsDV0R2nUiKuvQ@mail.gmail.com>
X-Gm-Features: Aa3M54rAuJ998Z3R9yMWYGkaB-CAI42YY1r7W8W4TZafMrjZ0eZirzA4beamNN0
Message-ID: <CAD++jLk1mC3A-dk7QVqb8fLhiGVewJSAOKzgBsDV0R2nUiKuvQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ASoC: wm8962: implement GPIO .get/.direction_input callbacks
To: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com, cosmin.stoica@nxp.com, 
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:58=E2=80=AFPM Laurentiu Mihalcea
<laurentiumihalcea111@gmail.com> wrote:

> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
>
> The WM8962 codec provides two GPIO pins: GPIO5 and GPIO6, which can be
> used as inputs. Implement the GPIO .get callback to allow consumers to
> make use of them. Also implement the .direction_input callback to allow
> consumers to set the pin's GPIO function and direction to input using the
> GPIO API (instead of gpio-cfg).
>
> One important detail to remember is that the .get callback will not
> function correctly if the input pins have debouncing enabled and DBCLK
> is not enabled. In particular, for MR-NAVQ95 where GPIO5 is used for
> headphone detection (LOW =3D unplugged, HIGH =3D plugged), what would hap=
pen
> is the get() function would always return 0 even if the headphones were
> plugged in. This would happen whenever DBCLK wasn't enabled (or, rather,
> when SYSCLK wasn't enabled since DBCLK should be enabled automatically).
>
> We might be able to get around the aforementioned limitation by force
> enabling SYSCLK before reading the pin's state. See TODO from the code.
>
> Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
