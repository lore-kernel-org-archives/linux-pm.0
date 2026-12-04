Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369965;
	b=nx7iyZ0h4KzYEsc8gDOkCdfhxxdl72u6Gkt5u3iPwoDJBl5KNU4gTqLTuy0ZTreNh8ij
	 0OKSsYwvNIcM1f1Zm3XKlL2GnManPZ1O4f3jPrCc7ZzF8bxQZVaQE+6sBjK61SNFUI7LZ
	 52T5wNckrF/5z1cFGDBnSeXi91Q+3W9ejVOMi6Die6PvV6BvcpElDdj19hT0iwC6R92gR
	 j1oUlNp545nAeBYpm3pmvJPCbkYQub7220rETzmqiYZ8OpycqeweNbGLTB1I6bvQIdeWH
	 XtbrqpS7pdmP/pgDXGE2E3aLQvWyvcBcevJMbLuq3QHazofvgtLX6WPXME8CbWYoo6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369965;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5Y9rnHahapqeXytgd75tFY/ImRHr8YeFOFIUu8q1AKc=;
	b=SrFYj+xZm0QN6E0IubMNIlnh3w170e0dAC6CR86SNk1wbjkwdrgboy8z1zj5fvT7sHKt
	 dC/kbFeEMzi35ZQ1e9vZuD8iRwWYpdSbVYVOFf4S52GSWzImJeAOBb2ZtwlgvunL0rnqY
	 PkmltQs9Yno1nMoYru8QKLSKjNs7NEBgC++XHt6K95FsT5IypRnQs1ediRvV3cwoah85o
	 l77xUm1kwYdmK/z5MXRx95naMU8OJcXIha28EXJxiFVyfa38CVlkn1mSflw+2Mtvfrqor
	 atG7QPDSeUZQ7PYazvQeX6thvKa0DcFgP3SOgdjQYBM5L1WK5CWfVa1RDwFFx7G0rrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmp8DYd4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE767606A332
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmp8DYd4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DCEA1F00933
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369965;
	bh=5Y9rnHahapqeXytgd75tFY/ImRHr8YeFOFIUu8q1AKc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cmp8DYd4IT1lfsBZWFC7vit7Gc4k0mrO7zlij4L2W6oh+kDWsN10BB3ntzPImZJXv
	 ERJcXgfeHE+cqYzfu+ljH3b60rnchYXBgpvcZKcOh94GL8xbZ33YonZYmF/RrTbWY1
	 Rv82uuUNrFO/gCHxKMY6wetG1NoftPVWk2nNVGZYCREksBnSWvL8l8NgMkzELCK0TX
	 E3Fgfq5CqAQmbZWuXrVJ/QsyihyY/iC780UeT3T1feJBtgjFYRa+tMMazapOTXUEeH
	 PTUyIyteV+980bv4vVUPctMMr5Z3xdb/w6icxUgGNFDUf/MExN+cBl0dyVi42gg0ps
	 7crq2iqqBvdHA==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so637641a12.3
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 23:39:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG5sFswkp95uUpiPNeQxYBhRwh26wNztDed4B5nOOzYF7o4+AMYlCwwz3tBSk4ps/DiOC0N60Stkw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/m6FyayzGNQNsRjbg0Fz5eAfhVYSsSknmFklLamzVEWj3rUl9m
	ceS1GY3Ih4NXvVluwEj/PhHlUghccSmP3HG3d1IBeIVmU8DN2OoyFAWypG/Vl58XYidEIh9gTJ+
	7COk+Q8cdhDBEtGMzKBbDWkRaaeldD/g=
X-Received: by 2002:a05:6402:1ec8:b0:6b4:86e1:cc67 with SMTP id
 4fb4d7f45d1cf-6bcc1c0cd66mr601674a12.27.1796369964135; Thu, 03 Dec 2026
 23:39:24 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
From: Saravana Kannan <saravanak@kernel.org>
Date: Thu, 3 Dec 2026 23:39:12 -0800
X-Gmail-Original-Message-ID: <CACRMN=d7x2jO28Z+96jxtNkB_MGA2-76=C+XUPDi=X3zJhJvJA@mail.gmail.com>
X-Gm-Features: Aa3M54q9qqImRXPdO6jA6_E32YAFimJ5AZrSLN9k4_puGJqnYoHfZcv3IQ8yJF0
Message-ID: <CACRMN=d7x2jO28Z+96jxtNkB_MGA2-76=C+XUPDi=X3zJhJvJA@mail.gmail.com>
Subject: Re: [PATCH] driver core: fw_devlink: Print supplier's OF node for a
 pending sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, driver-core@lists.linux.dev, 
	Geert Uytterhoeven <geert@kernel.org>, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 9:04=E2=80=AFAM Ulf Hansson <ulf.hansson@oss.qualcom=
m.com> wrote:
>
> The current message that is printed when a supplier is waiting for a
> pending consumer may in some cases be misleading. More precisely, when a
> supplier represents multiple providers that share the same OF node, one
> expects that it's the provider's device name that is printed, rather than
> the supplier's device name.
>
> Unfortunately fixing this accordingly isn't straightforward, as we don't
> have access to the provider's device at this point. Instead, let's improv=
e
> the situation by printing the name and the unit address for the supplier'=
s
> OF node, as it's a better indication for where the consumer belongs to.
>
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> ---
>  drivers/base/core.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index 44f79f427b6b..4737a6b2de86 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -1856,8 +1856,12 @@ static int fw_devlink_dev_sync_state(struct device=
 *dev, void *data)
>                 return 0;
>
>         if (fw_devlink_sync_state =3D=3D FW_DEVLINK_SYNC_STATE_STRICT) {
> -               dev_info(sup, "sync_state() pending due to %s\n",
> -                        dev_name(link->consumer));
> +               if (sup->of_node)
> +                       pr_info("%pOFP: sync_state() pending due to %s\n"=
,
> +                               sup->of_node, dev_name(link->consumer));

Can you please check for fwnode instead and use the corresponding %p
printk format?

Once that's fixed:
Reviewed-by: Saravana Kannan <saravanak@kernel.org>

Thanks,
Saravana


> +               else
> +                       dev_info(sup, "sync_state() pending due to %s\n",
> +                                dev_name(link->consumer));
>                 return 0;
>         }
>
> --
> 2.43.0
>
