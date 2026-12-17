Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493460;
	b=av36ZE13aZ/na7dyiyfg8uykd9OoksZS6FlUkEqDW9ehR/xh+GGFZnhRBGXXHAxM+e8Q
	 m9r1cOWG2omzTYFenfxgEUf0caSHegD8QlGy9GZkdGv2OHxI3Xv0ola1e4ZzcpCPgg+Nm
	 Aar/5i0+bFOg4tKu/fZi6gFE4MgIzjovyqfdxLBx3KV9WTgUiWU1QWjEE0BYirrOJah86
	 r1eaiz4bKyKGWSVo/dLisLFZVbKjK6zF4ad+q9H5P26tQjHljEWDd+4wC7JJZotL9SfrQ
	 9aRgAp9VGpVGndqLtziBr6ZPJUlB+6Nmgo1P6UHCbE152vCyaE9ey90QnWfeNMhEv7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493460;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RHycF6w5sCcqU93QmPYaCFjQbVAEoTmEy1C9BsoB4x8=;
	b=pTGHZ5OkqsfALAmGRtpZ/UXMeUot7xB6WbrQLIizRncJq8+g7k1KJUf0xw/p5SZ9xJkZ
	 fOTizJeT66e9NVgjuzcNlvnLzoUE3IvHyZrE2gIjZu4QoRmLYpYHHzH0tsbM7oJkKE0tM
	 aOACyVkMJtknIIA5HRnWMaGmF1RYUrEylrW3BYAyzNoO+99r5jQYo/c/18unfv2AJCXqO
	 FtQiPyuicBN9YcBGx2MflXw76sWgJRgigEg73wLk2oXIBHFMLiEcKiOVrZA5EI/uUMIOt
	 BsFvbqgZc0ElCg5+eKEXjrr9Pdz8OwSHh/Vvl0phlww/or8qZzeNNInKCSQBptUdnbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=exVHF9iJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CED606A31D;
	Thu, 17 Dec 2026 07:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=exVHF9iJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 397301F01564;
	Thu, 17 Dec 2026 07:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797493459;
	bh=RHycF6w5sCcqU93QmPYaCFjQbVAEoTmEy1C9BsoB4x8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=exVHF9iJ8zo2Cn7WjwLASVMH9hrjT9MvwQhPsPvQyig5AGkXYFXmm/wEOP8MJSyFm
	 S8HDwleJRM8TIk1wUz7Cvy3ofT4RlXPy5jj9Q95VVWHPhs3zypwd0LGbVQ+nxCR5ng
	 pEG8zSiRNWW21mZCs8xfVXsWdem+9uO5X4CGsXoE=
Date: Thu, 17 Dec 2026 08:44:03 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
	Sebastian Reichel <sre@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>, akpm@linux-foundation.org,
	Benson Leung <bleung@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
	avaneesh.dwivedi@oss.qualcomm.com,
	Umang Chheda <umang.chheda@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>, kernel test robot <lkp@intel.com>,
	Francesco Valla <francesco@valla.it>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
Message-ID: <2026121748-amid-backpack-c83f@gregkh>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com>
 <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
 <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
 <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
 <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev>
 <ayHt_maLIjz7onaH@saturn>
 <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
 <CANhJrGPT=OcZzDW8bb-mMNS-m_vUgFWSZNscQE9Z-W+hdHS=vQ@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANhJrGPT=OcZzDW8bb-mMNS-m_vUgFWSZNscQE9Z-W+hdHS=vQ@mail.gmail.com>

On Thu, Dec 17, 2026 at 09:30:17AM +0200, Matti Vaittinen wrote:
> to 17.12.2026 klo 8.31 Faruque Ansari
> (faruque.ansari@oss.qualcomm.com) kirjoitti:
> 
> > Sashiko feedback, the ABI Documentation timestamp and copyright-year
> > updates to January 2027,
> 
> I have never quite understood the copyright year updates. Why that is
> done? I have always thought the copyright year is the year of the
> first publication. Year when the copyright begins. I might understand
> updating the copyright year when major changes are done, if it is to
> avoid copyright expiring. However, my understanding is that the
> copyright expiration is something like 70 years? Thus, to me it feels
> we should keep the first date just to avoid the hassle if someone has
> copied the work and published it _before_ our advertised copyright
> year. So, to me updating the year is counter intuitive. Well, I am no
> lawyer and there may be reasons I am not aware of. Hence this genuine
> question why the date should be updated?

There is a free online course on the lf site somewhere about copyright
and why many companies like to keep updating the dates on their files
like this.  It's a valid thing, if not very annoying, as you point out.

That being said, attempting to put 2027 on a file already is obviously
not ok to do :)

thanks,

greg k-h
