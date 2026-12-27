Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412732;
	b=IWHvg0Uj0t66ph0TuEU7eyIYGZSawlTWDQDW6KDT5G2O6bb2xx1PFg+3aNUNvRGZ16Ys
	 ulgcl4jKvwY2vbHdWBb5lXPNA9HLQDqN7etW8EKAq/fLfnF+nWbzZ1feNi3hDu4ahCRyj
	 4oOqv6QXT4MssGLNI7Azy25Pj38exxtndoj3LHKXnTNHDIlghySNU0CVHKdBLZ2zzohVJ
	 cSxAJ9K49M5EsKaacAapJ18HqkA6jAaWMkxEmS1EJSrU/NnMNLkTl+1nBBCueVNpzv8rw
	 hBaNQqtAOXon1B4zk3DufREjU/BEM//ma1c1nIsDbV5tNqjm08xoUj1NJeAt60LOcjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412732;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UNwpFAINjsJJKH3iBQ/nFx0vWX7NL8MgXmhycjJaGsU=;
	b=1eUojIdoeFfZCq4vOCzmU3VFzTuca7w9Bw5c/2oIC4cZdlsfr7YSztfbApW7DiAj5GVi
	 kLrKbEjQynmt7s0SeU699rjT67tjuz/adtvkh0YbX3pH2xP6OM5FmgZUo0ZDtAM9LpLXS
	 EwLVztDim4oe+iywzFp12Dh3Ai8bQqhvOVqKIJ6QWKYJdEgb8Iu91vEKcmEtRfzqzFOD4
	 72MNhhkOmMsJEFd289HOYJzNrKibKgl3brjUa1G/YKkrO4khsmCZJHg41duPEVJDM2ieT
	 5CG1kY+jTutfL2eA8Wk+kDTRz0SSQ7oQ30sk/9ccrOTzC95l0vSY+wKEiJMHhT7IZ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhcVM+fD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845C3606A31F;
	Sun, 27 Dec 2026 23:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhcVM+fD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F111F000DA;
	Sun, 27 Dec 2026 23:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798412732;
	bh=UNwpFAINjsJJKH3iBQ/nFx0vWX7NL8MgXmhycjJaGsU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=EhcVM+fDIpK0o9HKPalJuPTz9Z5spCdngSwlwPBVW7WRp7q5w98a/dCxfuMme24QN
	 FeP8equB1FBqZSNYGOwyvZchivOLLgmRQjI4iqAdtW6Oeg+Dq96FHECZIHvJLkGxGL
	 ndyOvSEPIQopmHpOPYVHRBfDjHJc07vR8aoyqseyQhQiqCMUsicfRy1ahlGKYqkAkR
	 1AwbkkTxykJtEmUnpu6iJvDotrJygts+FTNwyYNefYZejfU/E8W/iIAUmnjhB1Oqc6
	 u1VfnIHpX18eQcajBTWhAAR4NirIfG1QhUHFfkn/qH+HEWwdt7hgUCJRH0pr0M90+w
	 ax4K48uMFZHNA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 1D0864172D7A;
	Sun, 27 Dec 2026 23:05:30 +0000 (GMT)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC 29/48] ASoC: codecs: msm8916-wcd-analog: Support
 devices created by the PMIC driver
From: Mark Brown <broonie@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Sebastian Reichel <sre@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-sound@vger.kernel.org
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-29-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-29-b3488aad9392@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 23:05:17 +0000
Message-Id: <179841271702.962067.18028455594280198806.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=549; i=broonie@kernel.org;
 h=from:subject:message-id; bh=4XrK1qElzPO17pXBb4DISALGgiufHv/6zDcSxH1VbR8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINZ+7MTnx8h03h2P3U+1U7XkyqLt80+f3xufwL9kk8V
 BG5kWDf11HKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJNAcz/PdM7QhUmcR5Yn78
 9FOZb45/W/NKoMMsoZXljZ64xnej6COMDL860su4XKV8/sx5lW912fXPtoqFy+Z0Ki6Z1WF7cL+
 qJDcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 27 Dec 2026 05:55:33 +0200, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> wrote:
> The driver gets the initial register values from the OF match data. This
> prevents it from being used if the codec is instantiated by the PMIC
> driver, as such a device has no compatible property.
> 
> Use the helper which supports both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> [...]

Acked-by: Mark Brown <broonie@kernel.org>

-- 
Mark Brown <broonie@kernel.org>
