Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126496;
	b=kVI9RXtDxkVTF/Vmz458H9S6oP2eMdGdgsj4SXZpJZN7gJsUvobweebr9rV2jaKWZvK2
	 8dcHzvw4lCaB+TSkqI1YsWhchBw6XzncwSj0w4nt9zoMsfSfseltqTlBoDgVfjv7QSqtM
	 Tc275eIO7H7i7Ix0Frm+J7oluYSQFNhh3xmyfygtJA9nW21KL/w+/HNRChtuubSkbh68E
	 eiFJb7baVvp7P1DSdqipZz5hlx7VVgG6G6NoZFy1dvf8LRLWRzbApA2GmBWQmGqphtrh0
	 mtGy97Iip1nYycCS7ATdgLtjqY5oR3swBlwRWQMChiVtYbsT+ezyqPEb34+53lXCdHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126496;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CIOO71IqsYxFjp1rI+rg5MylsTrUL8XLZ6YDJH32A3U=;
	b=Sf/cRh2VBgajfp748xHNBRRWXcxZrZYq8ugkI+DBDslntWVDNuBjPyweLDNDmHta3ofW
	 Cx/18FnFYlnVzHicBWBl/M1eXqUAiIK/qMUAFkF73GfAiAAqAP5ZxJgMb4RblJaWTnEsD
	 hQbDcQ2gMYnOxQ3MQWncO9s7KqquG6AUTrie9ZMsvq8A/8/dEYDyof1SiEuptFzGVD0j5
	 zn6mAnSPQGwzRwckzsMFDwYwnMlRHmJpmjMicYFKNNTTZ8Z62cEGXnfupS/23YOsHUcSz
	 c+iCJku3Nd6SiOmu1BgVFZgQlpikgal/z/FcJN/fmoKfPFGvLhAfzhL+HAXNIOwk7Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/5u4oBi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AF7606A320
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 12:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/5u4oBi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31CE81F0089A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 12:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126496;
	bh=CIOO71IqsYxFjp1rI+rg5MylsTrUL8XLZ6YDJH32A3U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=l/5u4oBimHrdUMjl7EUwLWi9BmhcvXURA03g/9iK6E17pmRYJYg8BJhxeyXM1Pgv0
	 M19Ojv8SLwITlU2Pmnn4gcCQevTBnE5eOFHqXG1UbjfnOoKn7JOE5PKcTikOmQ0VkI
	 NoLQgpi/5w7xDWjuRVYlRkvBmoBLatIFcunqDmMhbHcL1GZ6u/1EjtXcUFSf4bJBZw
	 Wb8x48+xcxMfNHwCoToz2ooaQjnWpYe61mn6AcMMmM8tCmi/SnLRQwIGejLfOL/ZgO
	 idUyYHuZsI80qYggMitwbmm5VsMuvxUEiaoRy0ruNqI95Eu2xbSdM/N43mar4vxMCl
	 JAIJ/aqvKrGsw==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso11157195e87.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 04:01:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEitaqdoZWpHgPxGZaIXWKV/Dve3cBGO+vzdHXkV9VZaThBrtdyJIPDMwr3BJsKBb6wDdC7+HQIfg==@vger.kernel.org
X-Gm-Message-State: APuU4Z98Tr0j90J7i+j07h9Pw9QfmG8fWuaM4mRFCugHVfNHX/4nVcs+
	OTQEWT6d9ozMcZvlzD6JGOgXJQnqsV/YdGUtwX8I6kGLfNasIvI2NAzgj/Ec2EJ9pFcApWYBi4/
	dWrZZug33JWd6DE697QgjNN/hdbQRqDU=
X-Received: by 2002:a05:6512:3e02:b0:5b6:1a7c:59dc with SMTP id
 2adb3069b0e04-5c1bc8c9cc9mr11275999e87.54.1796126494594; Tue, 01 Dec 2026
 04:01:34 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <4779892.LvFx2qVVIh@rafael.j.wysocki> <3450859.44csPzL39Z@rafael.j.wysocki>
 <aw3635h4xXhLGlWF@google.com> <aw3_5A9wlL9-Z5gO@google.com>
In-Reply-To: <aw3_5A9wlL9-Z5gO@google.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 1 Dec 2026 13:01:17 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gUE0JL3E+6VTXgo6TuVx9tbLKUJ3p9KZXdbmYmSwD-sA@mail.gmail.com>
X-Gm-Features: Aa3M54pJCogvETdjI0mjffubGFENufR4Oc-IVBHceBAKd-VY_vFMzcXHSuHOpyM
Message-ID: <CAJZ5v0gUE0JL3E+6VTXgo6TuVx9tbLKUJ3p9KZXdbmYmSwD-sA@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] PM: runtime: Avoid suspends without respecting
 autosuspend delay
To: Brian Norris <briannorris@chromium.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:59=E2=80=AFPM Brian Norris <briannorris@chromium=
.org> wrote:
>
> On Mon, Nov 30, 2026 at 02:38:23PM -0800, Brian Norris wrote:
> > On Tue, Nov 24, 2026 at 04:35:08PM +0100, Rafael J. Wysocki wrote:
> > > @@ -333,6 +336,16 @@ void pm_runtime_release_supplier(struct device_l=
ink *link)
> > >  {
> > >     struct device *supplier =3D link->supplier;
> > >
> > > +   /*
> > > +    * Since rpm_suspend() may run as a whole right after the loop be=
low,
> > > +    * prevent it from suspending the supplier without respecting its
> > > +    * autosuspend delay.  The last_busy update cannot be reordered w=
ith
> > > +    * the usage counter update in pm_runtime_put_noidle(), which is =
fully
> > > +    * ordered and pairs with the read memory barrier in
> > > +    * pm_runtime_autosuspend_expiration().
> > > +    */
> > > +   pm_runtime_mark_last_busy(supplier);
>
> [...]
>
> > Perhaps this this last_busy update should go inside the 'if'? Or
> > otherwise refactor this function to be less subtle.
>
> Sorry, there's no 'if' in pm_runtime_release_supplier() -- it's a
> 'while' loop.
>
> We could move it into the 'while', although that'd probably induce
> redundant mark_last_busy updates. So perhaps the "otherwise refactor"
> option would be more attractive?

A rather obvious thing would be to move the
pm_runtime_mark_last_busy() call right before pm_runtime_put_noidle()
which is fully ordered and only called when the supplier's usage count
actually goes down.

I'd prefer to cut a separate patch for that though.
